import { useEffect, useRef, useState } from "react";
import { motion } from "framer-motion";
import { playAudio } from "../App";

const Key = ({ val, keyID, x, removeKey, difficulty }: {
    val: string,
    keyID: string,
    x: number,
    removeKey: (keyid: string, success: boolean) => void,
    difficulty: number
}) => {
    const keyRef = useRef<HTMLDivElement>(null);
    const [y, setY] = useState(0);
    const [canPress, setCanPress] = useState(false);
    const [failed, setFailed] = useState(false)

    useEffect(() => {
        const interval = setInterval(() => {
            const area = keyRef.current!.parentElement!.querySelector(".area") as HTMLDivElement;
            const keyRect = keyRef.current!.getBoundingClientRect();
            const areaRect = area.getBoundingClientRect();

            if (keyRect.bottom <= areaRect.bottom && keyRect.top >= areaRect.top) {
                setCanPress(true)
            }

            if (keyRect.bottom < areaRect.top) {
                playAudio("timedButton/error.mp3")
                setFailed(true)
                clearInterval(interval)
            }

            if (!failed)
                setY(y => y + 5)

        }, difficulty)

        return () => {
            clearInterval(interval)
        }
    }, [y, failed])

    useEffect(() => {
        if (failed)
            setTimeout(() => {
                removeKey(keyID, false)
            }, 1000)
    }, [failed])

    useEffect(() => {

        const keydown = (e: KeyboardEvent) => {
            if (e.key.toLowerCase() === val.toLowerCase()) {
                if (canPress) {
                    playAudio("./timedButton/ding.mp3")
                    removeKey(keyID, true)
                } else {
                    playAudio("./timedButton/error.mp3")
                    setFailed(true)
                }
            }
        }

        window.addEventListener("keydown", keydown)

        return () => {
            window.removeEventListener("keydown", keydown)
        }
    }, [canPress])


    return (
        <div
            style={{ bottom: y, left: x }}
            className={`key ${canPress ? "pressable" : ""} ${failed ? "blink" : ""}`}
            ref={keyRef}>
            {val}
        </div>
    )
}

interface IKey {
    value: string,
    initialX: number,
    id: string
}

const DEFAULT_FAIL_COUNT = 3
const ALPHABET = "abcdefghijklmnopqrstuvwxyz".split("")

const TimedButton = ({locales, wrongCount = DEFAULT_FAIL_COUNT, sequence = ALPHABET, difficulty = 5 }: {locales: {[key:string] : string}, wrongCount: number, sequence: string[], difficulty:number }) => {

    const areaRef = useRef<HTMLDivElement>(null);
    const [gameState, setGameState] = useState<"playing" | "failed" | "won">("playing")
    const [score, setScore] = useState(0)
    const [failCount, setFailCount] = useState(0)
    const [keys, setKeys] = useState<IKey[]>([])

    const removeKey = (keyid: string, success: boolean) => {
        setKeys(keys => keys.filter(key => key.id !== keyid))
        if (success) {
            if (score === 5) {
                playAudio("./timedButton/win.mp3")
                setGameState("won")
                return;
            }
        } else {
            setFailCount(failCount => failCount + 1)
        }
        setScore(score => score + 1)
    }

    const getRandomKey = () : string => {
        const randomKey = sequence[Math.floor(Math.random() * sequence.length)]
        if (keys.find(key => key.value.toLowerCase() === randomKey.toLowerCase())) {
            return getRandomKey()
        } 
        return randomKey
    }

    useEffect(() => {
        if (failCount === wrongCount)
            setGameState("failed")
    }, [failCount])

    useEffect(() => {


        let gameInterval: number;
        switch (gameState) {
            case "playing":
                gameInterval = setInterval(() => {
                    const randomKey = getRandomKey()
                    setKeys(keys => {
                        const key = {
                            value: randomKey,
                            initialX: Math.random() * (areaRef.current!.clientWidth - 50),
                            id: crypto.randomUUID()
                        }
                        return [...keys, key]
                    })
                }, 1000)
                break;
            default:
                setTimeout(() => {
                    window.postMessage({
                        type: "UnloadMinigame",
                        url: "timedButtonStatus",
                        props: {
                            success: gameState === "won" ? true : false
                        }
                    }, "*")
                }, 5000)
                break;
        }

        return () => {
            clearInterval(gameInterval)
        }
    }, [gameState, keys])

    return (
        <div className="wrapper centered" id="timedButton">
            <div className="container">
                {
                    gameState === "playing" ? (
                        <>
                            <div className="header">
                                <h2>{locales["input-override"]}</h2>
                                <p>{locales["correct-key"]}</p>
                            </div>
                            <div className="area" ref={areaRef}></div>
                            {
                                keys.map((key) => <Key
                                    val={key.value}
                                    keyID={key.id}
                                    key={key.id} x={key.initialX}
                                    difficulty={difficulty}
                                    removeKey={removeKey}
                                />)
                            }
                        </>
                    ) : gameState === "failed" ? (
                        <motion.div
                            initial={{ opacity: 0, y: -20 }}
                            animate={{ opacity: 1, y: 0 }}
                            className="status">
                            <h2>{locales["time-button-failed-title"]}</h2>
                            <p>{locales["time-button-failed-desc"]}</p>
                        </motion.div>
                    ) : (
                        <motion.div
                            initial={{ opacity: 0, y: -20 }}
                            animate={{ opacity: 1, y: 0 }}
                            className="status">
                            <h2>{locales["time-button-success-title"]}</h2>
                            <p>{locales["time-button-success-desc"]}</p>
                        </motion.div>
                    )
                }
            </div>
        </div>
    )
}

export default TimedButton;