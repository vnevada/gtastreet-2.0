import { motion, useAnimationControls } from "framer-motion";
import { SVGProps, useEffect, useState } from "react";
import { FaLock, FaLockOpen } from "react-icons/fa6";
import { playAudio } from "../App";

const TimedAction = ({ unlockCount = 3 }: { unlockCount: number }) => {
    interface IArea {
        [key: string]: (props: SVGProps<SVGSVGElement>) => JSX.Element;
    }

    const areas: IArea = {
        Easy: (props) => <svg {...props} width="66" height="250" viewBox="0 0 66 250" xmlns="http://www.w3.org/2000/svg">
            <path d="M0.647636 4.25926C21.8421 -1.41977 44.158 -1.41976 65.3524 4.25928L61.5585 18.4185C42.8495 13.4054 23.1506 13.4054 4.44159 18.4185L0.647636 4.25926Z" fill="currentcolor" />
        </svg>,
        Medium: (props) => <svg {...props} width="34" height="250" viewBox="0 0 34 250" xmlns="http://www.w3.org/2000/svg">
            <path d="M0.68421 1.06939C11.5147 -0.356465 22.4853 -0.356466 33.3158 1.06939L31.4068 15.5693C21.8435 14.3102 12.1564 14.3102 2.59316 15.5693L0.68421 1.06939Z" fill="currentcolor" />
        </svg>,
        Hard: (props) => <svg {...props} width="17" height="250" viewBox="0 0 17 250" xmlns="http://www.w3.org/2000/svg">
            <path d="M0.368927 0.233149C5.59157 -0.086282 10.8291 -0.077474 16.0507 0.25952L15.1087 14.8542C10.4981 14.5566 5.87336 14.5488 1.26176 14.8309L0.368927 0.233149Z" fill="currentcolor" />
        </svg>
    }
    type Difficulty = "Easy" | "Medium" | "Hard";

    const difficultyThresholds: { [key: string]: number } = {
        Easy: 15,
        Medium: 7.5,
        Hard: 4
    }

    const wrapperControls = useAnimationControls()
    const [angle, setAngle] = useState({
        stopped: false,
        spinning: true,
        angle: 0
    });
    const [unlocked, setUnlocked] = useState(1)
    const [difficulty, setDifficulty] = useState<{ difficulty: Difficulty, angle: number }>(
        { difficulty: Object.keys(areas)[Math.floor(Math.random() * 3)] as Difficulty, angle: Math.floor(Math.random() * 360) + 1 }
    )


    const GameArea = areas[difficulty.difficulty];

    useEffect(() => {
        let timeout: number = 0;
        if (angle.stopped) return clearTimeout(timeout)
        if (!angle.spinning) {
            timeout = setTimeout(() => {
                setAngle(angle => ({ ...angle, spinning: true }))
            }, 250)
        } else {
            timeout = setTimeout(() => {
                if (angle.angle < 360) {
                    setAngle(angle => ({ ...angle, angle: angle.angle + 1 }))
                } else {
                    setAngle(angle => ({ ...angle, angle: 0 }))
                }
            }, 5)
        }
        return () => clearTimeout(timeout);
    }, [angle])


    useEffect(() => {
        if (unlocked !== unlockCount + 1) {
            setDifficulty({ ...difficulty, angle: Math.floor(Math.random() * 360) + 1 })
            setAngle({ ...angle, angle: 0 })
        }
    }, [unlocked])

    useEffect(() => {
        const onKeydown = (e: KeyboardEvent) => {
            if (e.key === " ") {
                if (angle.angle >= difficulty.angle - difficultyThresholds[difficulty.difficulty] && angle.angle <= difficulty.angle + difficultyThresholds[difficulty.difficulty]) {
                    setUnlocked(unlocked + 1)
                    playAudio("./timedAction/lock.wav")
                    if (unlocked === unlockCount) {
                        setAngle({ ...angle, spinning: false, stopped: true })
                        setTimeout(() => {
                            window.postMessage({
                                type: "UnloadMinigame",
                                url: "timedActionStatus",
                                props: {
                                    success: true
                                }
                            }, "*")
                        }, 250)
                    }
                } else {
                    wrapperControls.start({ x: [0, 10, 0, -10, 0], transition: { duration: .25 } })
                    setAngle({ ...angle, spinning: false })
                    playAudio("./timedAction/error.mp3")
                }
            }
        }

        window.addEventListener("keyup", onKeydown)

        return () => window.removeEventListener("keyup", onKeydown)

    }, [angle, difficulty, unlocked])

    return (
        <motion.div
            animate={wrapperControls}
            className="wrapper centered" id="timedAction">
            <svg width="250" height="250" className="circle" viewBox="0 0 250 250" xmlns="http://www.w3.org/2000/svg">
                <path d="M250 125C250 194.036 194.036 250 125 250C55.9644 250 0 194.036 0 125C0 55.9644 55.9644 0 125 0C194.036 0 250 55.9644 250 125ZM14.6737 125C14.6737 185.932 64.0685 235.326 125 235.326C185.932 235.326 235.326 185.932 235.326 125C235.326 64.0685 185.932 14.6737 125 14.6737C64.0685 14.6737 14.6737 64.0685 14.6737 125Z" fill="currentcolor" />
            </svg>
            {
                !angle.stopped &&
                <GameArea className="area" style={{ rotate: `${difficulty.angle}deg` }} />
            }
            <svg className="pick" style={{ rotate: `${angle.angle}deg` }} width="10" height="250" viewBox="0 0 10 250"
                xmlns="http://www.w3.org/2000/svg">
                <path d="M0 34H10L6 23V0H4V23L0 34Z" fill="currentcolor" />
            </svg>
            <div className="locks">
                {
                    [...Array(unlockCount)].map((_, i) => {
                        if (i < unlocked - 1) {
                            return <FaLockOpen key={i} style={{ fill: "white" }} size="3vh" />
                        } else {
                            return <FaLock key={i} style={{ fill: "white" }} size="3vh" />
                        }
                    })
                }
            </div>
        </motion.div>
    )
}

export default TimedAction;