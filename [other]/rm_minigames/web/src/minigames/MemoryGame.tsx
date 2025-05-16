import { useAnimationControls, motion } from "framer-motion"
import { useEffect, useState } from "react"
import { playAudio } from "../App"

const AnimationButton = ({ failed }: { failed: boolean }) => {

    const variants = {
        failed: {
            hidden: { backgroundColor: "rgba(255, 129, 129, .5)" },
            visible: { backgroundColor: "rgba(255, 129, 129, 1)" }
        },
        won: {
            hidden: { backgroundColor: "rgba(129, 255, 133, .5)" },
            visible: { backgroundColor: "rgba(129, 255, 133, 1)" }
        }
    }

    return (
        <motion.div
            variants={variants[failed ? "failed" : "won"]}
            className="button"></motion.div>
    )
}

const Button = ({ isValid, preview, canPress, setGameState, handlePress, index }: {
    isValid: boolean,
    preview?: boolean,
    canPress: boolean,
    index?: number,
    setGameState: React.Dispatch<React.SetStateAction<"preview" | "idle" | "failed" | "won">>,
    handlePress?: (index: number) => void,
}) => {
    const buttonControls = useAnimationControls()

    const handleClick = () => {
        if (isValid) {
            buttonControls.start({
                backgroundColor: "rgb(129, 255, 133)",
                transition: { duration: 0.25, ease: "easeOut" }
            })
            if (handlePress) handlePress(index!)
            playAudio("memoryGame/pop.mp3")
        } else {
            buttonControls.start({
                backgroundColor: "rgb(255, 129, 129)",
                transition: { duration: 0.25, ease: "easeOut" }
            })
            setGameState("failed")
            playAudio("memoryGame/error.mp3")
        }
    }

    return (
        <motion.div
            animate={buttonControls}
            onClick={canPress ? handleClick : undefined}
            className={`button ${(isValid && preview) ? "preview" : ""}`}></motion.div>
    )
}

const GAME_SEQUENCE = [...Array(4 * 4)].map(() => Math.round(Math.random()))

const MemoryGame = ({ sequence = GAME_SEQUENCE }: { sequence: Number[] }) => {

    const MAX_SCORE = sequence.filter(x => x === 1).length
    const [gameState, setGameState] = useState<"preview" | "idle" | "failed" | "won">("preview")
    const [pressedIndexes, setPressedIndexes] = useState<number[]>([...Array(4 * 4)].map(() => 0))

    useEffect(() => {
        const PRESSED_SCORE = pressedIndexes.filter(x => x === 1).length 
        if (PRESSED_SCORE === MAX_SCORE)
            setTimeout(() => {
                playAudio("memoryGame/win.mp3")
                setGameState("won")
            }, 500)
    }, [pressedIndexes])

    const handlePress = (index: number) => {
        setPressedIndexes(prev => {
            const newPressedIndexes = [...prev]
            newPressedIndexes[index] = 1
            return newPressedIndexes
        })
    } 

    useEffect(() => {
        if (gameState !== "idle" && gameState !== "preview") {
            setTimeout(() => {
                window.postMessage({
                    type: "UnloadMinigame",
                    url: "multipleLockpickStatus",
                    props: {
                        success: gameState === "won" ? true : false
                    }
                }, "*")
            }, 2500)
        }
    }, [gameState])

    useEffect(() => {
        if (gameState === "preview") {
            setTimeout(() => {
                setGameState("idle")
            }, 2000)
        }
    }, [gameState])

    return (
        <div className="wrapper centered" id="memoryGame">
            {
                (gameState === "won" || gameState === "failed") ?
                    <motion.div
                        initial="hidden"
                        animate="visible"
                        transition={{
                            staggerChildren: .05
                        }}
                        className="board">
                        {
                            [...Array(4 * 4)].map((_, i) => {
                                return <AnimationButton failed={gameState === "failed"} key={i} />
                            })
                        }
                    </motion.div> : <motion.div
                        initial="visible"
                        className="board">
                        {
                            gameState === "preview" ?
                                [...Array(4 * 4)].map((_, i) => {
                                    return <Button isValid={sequence[i] === 1} key={i} preview canPress={false} setGameState={setGameState} />
                                })
                                : gameState === "idle" ?
                                    [...Array(4 * 4)].map((_, i) => {
                                        return <Button
                                            isValid={sequence[i] === 1}
                                            key={i}
                                            index={i}
                                            canPress={(gameState === "idle" && (pressedIndexes[i] === 0))}
                                            setGameState={setGameState}
                                            handlePress={handlePress} />
                                    })
                                    : ""
                        }
                    </motion.div>
            }
        </div>
    )
}

export default MemoryGame;