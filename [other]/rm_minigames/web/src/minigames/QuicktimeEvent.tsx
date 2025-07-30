import { useEffect, useState } from "react";
import { motion, useAnimationControls } from "framer-motion";
import { Key } from "../vite-env";
import { playAudio } from "../App";

const QuicktimeEvent = ({ keySequence }: { keySequence: Key[] }) => {
    const [currentKey, setCurrentKey] = useState<Key | null>(keySequence[0])
    const [status, setStatus] = useState({
        displayed: true,
        success: false
    })
    const controls = useAnimationControls()
    const timerControls = useAnimationControls()

    useEffect(() => {
        const onKeyDown = (e: KeyboardEvent) => {
            if (!currentKey) return
            if (e.key.toLowerCase() === currentKey.key.toLowerCase()) {
                setStatus({ displayed: false, success: true })
            } else {
                timerControls.stop()
            }
        }

        const incrementKey = () => {
            if (!currentKey) return
            if (!status.displayed && status.success) {
                playAudio("./quicktimeEvent/ding.mp3")
                setTimeout(() => {
                    const curIdx = keySequence.indexOf(keySequence.find(k => k.uuid === currentKey.uuid) as Key)
                    if (curIdx + 1 === keySequence.length) {
                        window.postMessage({
                            type: "UnloadMinigame",
                            url: "timedLockpickStatus",
                            props: {
                                success: true
                            }
                        }, "*")
                        return
                    }
                    setCurrentKey(keySequence[curIdx + 1])

                    setStatus({ displayed: true, success: false })
                }, 250)
            }
        }

        incrementKey()
        timerControls.start({ width: 0 })

        window.addEventListener("keydown", onKeyDown)

        return () => {
            window.removeEventListener("keydown", onKeyDown)
        }
    }, [status, currentKey])

    return (
        <div className="wrapper centered" id="quicktimeEvent">
            {
                (status.displayed && currentKey) &&
                <motion.div
                    animate={controls}
                    className="key">
                    <h1>{currentKey.key}</h1>
                    <div className="timer">
                        <motion.div
                            initial={{ width: "100%" }}
                            animate={timerControls}
                            transition={{ duration: currentKey.time / 1000, ease: "linear" }}
                            onAnimationComplete={() => {
                                controls.start({
                                    x: [0, 10, 0, -10, 0, 10, 0, -10],
                                    border: "1px solid red",
                                    transition: { duration: .3 }
                                }).then(() => {
                                    setTimeout(() => {
                                        window.postMessage({
                                            type: "UnloadMinigame",
                                            url: "timedLockpickStatus",
                                            props: {
                                                success: false
                                            }
                                        }, "*")
                                    }, 250)
                                })
                            }}
                            className="inside"></motion.div>
                    </div>
                </motion.div>
            }
        </div>
    )
}

export default QuicktimeEvent;