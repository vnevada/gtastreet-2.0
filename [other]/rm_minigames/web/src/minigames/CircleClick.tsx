import { useEffect, useState } from "react";
import { motion } from "framer-motion";
import { playAudio } from "../App";

interface CircleComp extends ICircle {
    removeCircle: (circleID: string, success: boolean) => void,
    setGameState: React.Dispatch<React.SetStateAction<"playing" | "failed" | "won">>,
    difficulty: number
}

const CIRCLE_SIZE = 10; // vh

const Circle = (
    { x, y, circleID, removeCircle, difficulty }: CircleComp
) => {

    return (
        <motion.div
            animate={{ scale: 0 }}
            transition={{
                duration: difficulty
            }}
            onAnimationComplete={_ => {
                removeCircle(circleID, false)
            }}
            onClick={_ => {
                playAudio("./circleClick/pop.mp3")
                removeCircle(circleID, true)
            }} className="circle" style={{
                left: x,
                top: y,
                width: CIRCLE_SIZE + "vh",
                height: CIRCLE_SIZE + "vh"
            }}></motion.div>
    )
}

interface ICircle {
    x: number,
    y: number,
    circleID: string
}

const randomNum = (x: number, y: number) => {
    return Math.floor(Math.random() * (y - x + 1)) + x;
}


const DEFAULT_MISS_COUNT = 3;
const DEFAULT_MAX_SCORE = 5;

const CircleClick = ({ locales, missCount = DEFAULT_MISS_COUNT, difficulty = 2, maxScore = DEFAULT_MAX_SCORE }: { locales: {[key: string] : string}, missCount: number, difficulty: number, maxScore: number }) => {
    const [circles, setCircles] = useState<ICircle[]>([])
    const [gameState, setGameState] = useState<"playing" | "failed" | "won">("playing")
    const [score, setScore] = useState(0)
    const [failCount, setFailCount] = useState(1)

    const removeCircle = (circleID: string, success: boolean) => {
        setCircles(c => c.filter(circle => circle.circleID !== circleID))
        if (success) {
            if (score === maxScore) {
                setGameState("won")
                return;
            }
            setScore(score => score + 1)
        } else {
            playAudio("./circleClick/error.mp3")
            setFailCount(failCount => failCount + 1)
            if (failCount === missCount) {
                setGameState("failed")
            }
        }
    }

    useEffect(() => {
        let gameInterval: number;
        switch (gameState) {
            case "playing":
                gameInterval = setInterval(() => {
                    setCircles(c => {
                        const circle = {
                            x: randomNum(0, (window.innerWidth - (window.innerHeight * CIRCLE_SIZE / 100))),
                            y: randomNum(0, (window.innerHeight - (window.innerHeight * CIRCLE_SIZE / 100))),
                            circleID: crypto.randomUUID()
                        }
                        return [...c, circle]
                    })
                }, 1000)
                break;
            default:
                setTimeout(() => {
                    window.postMessage({
                        type: "UnloadMinigame",
                        url: "circleClickStatus",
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
    }, [gameState])

    return (
        <div className="wrapper" id="circleClick">
            {
                gameState === "playing" ?
                    circles.map(c => <Circle
                        x={c.x}
                        y={c.y}
                        key={c.circleID}
                        circleID={c.circleID}
                        removeCircle={removeCircle}
                        setGameState={setGameState}
                        difficulty={difficulty}
                    />) : (
                        <div className="score">
                            <h1>
                                {gameState === "won" ? `${locales["won"]}` : `${locales["lost"]}`}
                            </h1>
                        </div>
                    )
            }
        </div>
    )
}

export default CircleClick;