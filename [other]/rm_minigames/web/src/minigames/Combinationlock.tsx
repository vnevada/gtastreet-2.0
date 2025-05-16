import { useEffect, useState } from "react";
import { FaCaretRight } from "react-icons/fa";
import { playAudio } from "../App";

const CombinationLock = ({ lockAngles }: { lockAngles: number[] }) => {
    interface LockProps {
        angle: number;
        cracked: boolean;
    }

    const [angle, setAngle] = useState(0)
    const ROTATION_SPEED = 1
    const LOCK_THRESHOLD = 10;
    const [lockTimer, setLockTimer] = useState<number | null>(null)
    const [locks, setLocks] = useState<LockProps[]>(lockAngles.map((angle) => ({ angle, cracked: false })))
    const currentLock = locks.find(lock => !lock.cracked)
    const inThreshold = currentLock && angle > currentLock.angle - LOCK_THRESHOLD && angle < currentLock.angle + LOCK_THRESHOLD
    const direction = locks.indexOf(currentLock!) % 2 === 0 ? "left" : "right"

    const setCrackedLock = (lockIdx: number) => {
        setLocks(locks.map((lock, i) => {
            if (i === lockIdx) {
                return {
                    ...lock,
                    cracked: true
                }
            }
            return lock
        }))
    }

    useEffect(() => {
        const onKeydown = (e: KeyboardEvent) => {
            if (e.key === "ArrowRight" && direction === "left") {
                setAngle(ang => {
                    if (ang >= 360) return ROTATION_SPEED
                    return ang + ROTATION_SPEED
                })
            } else if (e.key === "ArrowLeft" && direction === "right") {
                setAngle(ang => {
                    if (ang <= 0) return (360 - ROTATION_SPEED)
                    return ang - ROTATION_SPEED
                })
            }
        }

        window.addEventListener("keydown", onKeydown)

        return () => {
            window.removeEventListener("keydown", onKeydown)
        }
    }, [direction])

    useEffect(() => {
        if (!inThreshold && lockTimer) {
            return () => {
                clearTimeout(lockTimer)
                setLockTimer(null)
            }
        }

        if (inThreshold && !lockTimer) {
            const timer = setTimeout(() => {
                setCrackedLock(locks.findIndex(lock => lock.angle === currentLock!.angle))
                setLockTimer(null)
                playAudio("./combinationLock/lock.wav")
                const crackedCount = locks.filter(lock => lock.cracked).length
                if (crackedCount === locks.length - 1) {
                    setTimeout(() => {
                        window.postMessage({
                            type: "UnloadMinigame",
                            url: "timedLockpickStatus",
                            props: {
                                success: true
                            }
                        }, "*")
                    }, 500)
                }
            }, 5000)
            setLockTimer(timer)
        }
    }, [angle, currentLock])

    return (
        <div className="wrapper centered" id="combinationlock">
            <FaCaretRight className="arrow" size="10vh" />
            <FaCaretRight style={{ opacity: direction === "left" ? 1 : .5 }} className="arrow left" size="10vh" />
            <FaCaretRight style={{ opacity: direction === "right" ? 1 : .5 }} className="arrow right" size="10vh" />
            <img src="./combinationLock/lock.png" className={`circle ${inThreshold ? "shake" : ""}`} style={{ transform: `rotateZ(${angle}deg)` }} alt="" />
            <div className="locks">
                {
                    locks && locks.map((lock, i) => {
                        return (
                            <div key={i} className={`lock ${lock.cracked ? "cracked" : ""}`}></div>
                        )
                    })
                }
            </div>
        </div>
    )
}

export default CombinationLock
