import { useEffect, useRef, useState } from "react";
import { AnimatePresence, motion } from "framer-motion";
import { FaCaretLeft, FaCaretRight } from "react-icons/fa";
import { LockProps } from "../vite-env";

const AngledLockpick = ({ angles }: { angles: number[] }) => {

    const LOCK_THRESHOLD = 10;
    const HINT_THRESHOLD = 20;
    const [pickAngle, setPickAngle] = useState(0);
    const [pickTimer, setPickTimer] = useState<number | null>(0);
    const [locks, setLocks] = useState<LockProps[]>(angles.map(angle => ({ angle, cracked: false })))
    const [hasCracked, setHasCracked] = useState(false)
    const lockRef = useRef<HTMLDivElement>(null);
    const currentLock = locks.find(lock => !lock.cracked)
    const inHintThreshold = currentLock && pickAngle > currentLock.angle - HINT_THRESHOLD && pickAngle < currentLock.angle + HINT_THRESHOLD
    const inThreshold = currentLock && pickAngle > currentLock.angle - LOCK_THRESHOLD && pickAngle < currentLock.angle + LOCK_THRESHOLD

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

    const getAngle = (cx: number, cy: number, ex: number, ey: number) => {
        var dy = ey - cy;
        var dx = ex - cx;
        var theta = Math.atan2(dy, dx);
        theta *= 180 / Math.PI;
        if (theta < 0) theta = 360 + theta;
        return theta;
    }


    useEffect(() => {
        if (lockRef.current) {
            const onmove = (e: MouseEvent) => {
                const lockPositions = lockRef.current!.getBoundingClientRect();
                const lockX = lockPositions.left + lockPositions.width / 2;
                const lockY = lockPositions.top + lockPositions.height / 2;
                const angle = getAngle(lockX, lockY, e.pageX, e.pageY);
                setPickAngle(angle);
            }

            document.addEventListener('mousemove', onmove)

            return () => {
                document.removeEventListener('mousemove', onmove)
            }
        }
    }, [lockRef])


    useEffect(() => {
        if (!inThreshold && pickTimer) {
            return () => {
                clearTimeout(pickTimer)
                setPickTimer(null)
            }
        }

        if (inThreshold && !pickTimer) {
            const timer = setTimeout(() => {
                setCrackedLock(locks.findIndex(lock => lock.angle === currentLock!.angle))
                setPickTimer(null)
            }, 5000)
            setPickTimer(timer)
        }

    }, [pickAngle, currentLock])

    useEffect(() => {
        if (locks.every(lock => lock.cracked)) {
            setTimeout(() => {
                setHasCracked(true)
            }, 2000)
        }
    }, [locks])

    useEffect(() => {
        if (hasCracked) {
            window.postMessage({
                type: "UnloadMinigame",
                url: "angledLockpickStatus",
                props: {
                    success: hasCracked
                }
            }, "*")
        }
    }, [hasCracked])

    return (

        locks.length > 0 &&
        <AnimatePresence>
            <div className="wrapper centered" id="angledlockpick">
                {
                    !hasCracked &&
                        <motion.div
                            initial={{ opacity: 0 }}
                            animate={{ opacity: 1 }}
                            exit={{ opacity: 0 }}
                            key="lock"
                            ref={lockRef} className={`lock ${pickTimer ? "shake" : ""}`}>
                            <div className="pick" style={{
                                transform: `rotate(${pickAngle - 90}deg)`
                            }}>
                                {
                                    <AnimatePresence>
                                        {
                                            (inHintThreshold && !inThreshold) &&
                                            (pickAngle < currentLock!.angle ?
                                                <motion.div
                                                    initial={{ opacity: 0 }}
                                                    animate={{ opacity: 1 }}
                                                    exit={{ opacity: 0 }}
                                                    key="rightCaret"
                                                    className="caret right">
                                                    <FaCaretRight />
                                                </motion.div>
                                                : <motion.div
                                                    initial={{ opacity: 0 }}
                                                    animate={{ opacity: 1 }}
                                                    exit={{ opacity: 0 }}
                                                    key="leftCaret"
                                                    className="caret left">
                                                    <FaCaretLeft />
                                                </motion.div>)
                                        }
                                    </AnimatePresence>
                                }
                            </div>
                            <div className="locks">
                                {
                                    locks.length > 0 &&
                                    locks.map((lock, i) => {
                                        const { cracked } = lock
                                        return (
                                            <motion.div
                                                animate={{
                                                    backgroundColor: !cracked ? '#ff00000' : '#ffffff',
                                                    outline: !cracked ? '2px solid #ffffff' : '2px solid #ffffff00',
                                                    y: !cracked ? 0 : [0, 10, 0],
                                                }}
                                                key={i}
                                                className="indicatorLock">

                                            </motion.div>
                                        )
                                    })
                                }
                            </div>
                        </motion.div>
                }
            </div>

        </AnimatePresence>

    )
}

export default AngledLockpick
