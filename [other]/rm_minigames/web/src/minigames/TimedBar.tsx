import { useEffect, useState } from "react";
import { playAudio } from "../App";
import { AnimatePresence, motion } from "framer-motion";

const DEFAULT_MISS_COUNT = 3;
const DEFAULT_WIN_COUNT = 2;

const TimedBar = ({ locales, missCount = DEFAULT_MISS_COUNT, difficulty = 2, winCount = DEFAULT_WIN_COUNT }: { locales: {[key: string] : string}, missCount: number, difficulty: number, winCount: number }) => {
    const [isMoving, setIsMoving] = useState(true);
    const [keyPos, setKeyPos] = useState(0);
    const [keyDirection, setKeyDirection] = useState(1);
    const [clearCount, setClearCount] = useState(1);
    const [gameState, setGameState] = useState("playing")
    const [failCount, setFailCount] = useState(0);

    useEffect(() => {
        if (isMoving && gameState === "playing") {
            const interval = setInterval(() => {
                setKeyPos(prev => {
                    if (prev + keyDirection > 100 || prev + keyDirection < 0) {
                        setKeyDirection(prev => prev * -1);
                    }
                    return prev + keyDirection;
                })
            }, difficulty);
            return () => {
                clearInterval(interval);
            }
        }
    }, [keyDirection, isMoving, gameState])

    useEffect(() => {
        if (!isMoving) {
            setTimeout(() => {
                setIsMoving(true)
                setKeyPos(keyDirection === 1 ? 60 : 40);
            }, 500);
        }
    }, [isMoving, keyDirection])

    useEffect(() => {
        if (failCount === missCount) {
            setGameState("failed");
        }
    }, [failCount])

    useEffect(() => {
        if (gameState !== "playing")
            setTimeout(() => {
                window.postMessage({
                    type: "UnloadMinigame",
                    url: "timedBarStatus",
                    props: {
                        success: gameState === "won" ? true : false
                    }
                }, "*")
            }, 2500)
    }, [gameState])

    useEffect(() => {
        const onKeyDown = (e: KeyboardEvent) => {
            if (e.key === " ") {
                setIsMoving(false);
                if (keyPos > 45 && keyPos < 55) {
                    if (clearCount === winCount) {
                        setGameState("won");
                        playAudio("timedBar/win.mp3");
                    } else if (isMoving) {
                        setClearCount(prev => prev + 1);
                        playAudio("timedBar/ding.mp3");
                    }
                } else {
                    setFailCount(prev => prev + 1);
                    playAudio("timedBar/error.mp3");
                }
            }
        }

        window.addEventListener("keyup", onKeyDown);

        return () => {
            window.removeEventListener("keyup", onKeyDown);
        }
    }, [keyPos, isMoving, clearCount])

    return (
        <div className="wrapper centered" id="timedBar">
            <AnimatePresence mode="wait">
                {
                    gameState === "playing" ?
                        <motion.div
                            exit={{ opacity: 0 }}
                            key="bar"
                            className="bar">
                            <div className="area"></div>
                            <div className="key" style={{ left: keyPos + "%" }}></div>
                        </motion.div> :
                        <motion.h1
                            initial={{ opacity: 0 }}
                            animate={{ opacity: 1 }}
                            exit={{ opacity: 0 }}
                            key="message"

                            className="centered">
                            {gameState === "won" ? `${locales["won"]}` : `${locales["lost"]}`}
                        </motion.h1>
                }
            </AnimatePresence>
        </div>
    )
}

export default TimedBar;