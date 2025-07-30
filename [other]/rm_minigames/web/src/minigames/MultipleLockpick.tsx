import { useEffect, useState } from "react";
import { playAudio } from "../App";
import { motion, AnimatePresence } from "framer-motion";

const Key = ({ keyActive, area, setCurrentKey, setFailCount }: {
    keyActive: boolean,
    area: number,
    setCurrentKey: React.Dispatch<React.SetStateAction<number>>,
    setFailCount: React.Dispatch<React.SetStateAction<number>>
}) => {
    const THRESHOLD = 10
    const [keyPos, setKeyPos] = useState(100)
    const [keyDirection, setKeyDirection] = useState(1)

    const isWithinThreshold = keyPos >= area - THRESHOLD && keyPos <= area + THRESHOLD;

    useEffect(() => {
        if (keyActive) {
            const interval = setInterval(() => {
                if (keyPos >= 100) {
                    setKeyDirection(-1)
                } else if (keyPos === 20) {
                    setKeyDirection(1)
                }

                if (keyDirection === 1) {
                    setKeyPos(prev => prev + 1)
                } else {
                    setKeyPos(prev => prev - 1)
                }
            }, 10)
            return () => clearInterval(interval)
        }
    }, [keyActive, keyDirection, keyPos])

    useEffect(() => {
        const onKeyUp = (e: KeyboardEvent) => {
            if (e.key === " " && keyActive) {
                if (isWithinThreshold) {
                    setCurrentKey(prev => prev + 1)
                    playAudio("multipleLockpick/lock.mp3")
                } else {
                    setFailCount(prev => prev + 1)
                    setKeyPos(100)
                    playAudio("multipleLockpick/error.mp3")
                }
            }
        }

        window.addEventListener("keyup", onKeyUp)

        return () => {
            window.removeEventListener("keyup", onKeyUp)
        }

    }, [isWithinThreshold, keyActive])

    const calculateKeyPosition = (percentage: number) => {
        return (percentage * 21) / 100
    }

    return (
        <div className="key" style={{
            top: `${calculateKeyPosition(keyPos) + 1}vh`,
            backgroundColor: (isWithinThreshold && keyActive) ? "#7cff90" : "white"
        }}></div>
    )
}

const DEFAULT_MISS_COUNT = 3;

const MultipleLockpick = ({ locales, keyPositions, missCount = DEFAULT_MISS_COUNT }: { locales: {[key: string] : string}, keyPositions: number[], missCount: number }) => {
    const [currentKey, setCurrentKey] = useState(0)
    const [gameState, setGameState] = useState<"playing" | "failed" | "success">("playing")
    const [failCount, setFailCount] = useState(0)

    useEffect(() => {
        if (currentKey === keyPositions.length) {
            setTimeout(() => {
                playAudio("multipleLockpick/win.mp3")
                setGameState("success")
            }, 1000)
        }
    }, [currentKey])

    useEffect(() => {
        setTimeout(() => {
            if (gameState === "playing") return;
            window.postMessage({
                type: "UnloadMinigame",
                url: "multipleLockpickStatus",
                props: {
                    success: gameState === "success" ? true : false
                }
            }, "*")
        }, 2000)
    }, [gameState])

    useEffect(() => {
        if (failCount === missCount) {
            setGameState("failed")
        }
    }, [failCount])
    

    return (
        <div className="wrapper centered" id="multipleLockpick">
            <AnimatePresence mode="wait">
                {
                    gameState === "playing" ?
                        <motion.div
                            exit={{ opacity: 0 }}
                            key="container"
                        >
                            <div className="container" style={{
                                gridTemplateColumns: `repeat(${keyPositions.length * 2 - 1}, 1fr)`
                            }}>
                                {
                                    keyPositions.map((_, i) => (
                                        <>
                                            <div className="cell">
                                                <Key
                                                    keyActive={currentKey === i}
                                                    area={keyPositions[i]}
                                                    setCurrentKey={setCurrentKey}
                                                    setFailCount={setFailCount} />
                                            </div>
                                            {
                                                i !== keyPositions.length - 1 && <div className="cell"></div>
                                            }
                                        </>
                                    ))
                                }
                            </div>
                            <h1>Press <span className="key">SPACE</span>{locales["turn-green"]}</h1>
                        </motion.div>
                        : gameState === "success" ? <motion.h1
                            initial={{ opacity: 0 }}
                            animate={{ opacity: 1 }}
                        >{locales["success-lockpick"]}</motion.h1> : <motion.h1
                            initial={{ opacity: 0 }}
                            animate={{ opacity: 1 }}
                        >{locales["failed-lockpick"]}</motion.h1>
                }
            </AnimatePresence>
        </div>
    )
}

export default MultipleLockpick;