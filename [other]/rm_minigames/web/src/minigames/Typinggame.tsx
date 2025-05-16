import { useEffect, useState } from "react";
import { PiCircuitry } from "react-icons/pi";
import { AnimatePresence, motion, useAnimationControls } from "framer-motion";
import { SequenceKey } from "../vite-env";

const Typinggame = ({locales, initialSequence, duration }: {locales: {[key: string]: string}, initialSequence: string[], duration: number }) => {
    const TIMER_DURATION = duration || 20;
    const [sequence, setSequence] = useState<SequenceKey[]>(initialSequence.map(key => ({ value: key, pressed: false })) || [])
    const [status, setStatus] = useState<{
        status: "idle" | "failed" | "won",
        failIdx?: number
    }>({
        status: "idle"
    })
    const keyControls = useAnimationControls()

    useEffect(() => {
        const onKeydown = (e: KeyboardEvent) => {
            if (status.status !== "idle") return;
            const currentKey = sequence.find((key) => !key.pressed) || sequence[0]
            if (!currentKey) return;
            const index = sequence.indexOf(currentKey)
            if (e.key === currentKey.value.toLowerCase()) {
                const newSequence = [...sequence]
                newSequence[index] = { ...currentKey, pressed: true }

                setSequence(newSequence)
                keyControls.start({
                    scale: [1, .85, 1],
                    transition: {
                        duration: .3,

                    }
                })

                if (newSequence.every((key) => key.pressed)) {
                    setStatus({ status: "won" })
                }
            } else {
                setStatus({ status: "failed", failIdx: index })
            }
        }

        window.addEventListener("keydown", onKeydown)

        return () => {
            window.removeEventListener("keydown", onKeydown)
        }

    }, [sequence, status])

    useEffect(() => {
        let timeout: number | null = null;
        if (status.status !== "idle") {
            timeout = setTimeout(() => {
                window.postMessage({
                    type: "UnloadMinigame",
                    url: "typingGameStatus",
                    props: {
                        success: status.status === "failed" ? false : true   
                    }
                }, "*")
            }, 5000)
        }

        return () => {
            timeout && clearTimeout(timeout)
        }
    }, [status])

    return (
        <AnimatePresence>
            {
                sequence.length > 0 &&
                <div className="wrapper centered" id="typinggame">
                    <motion.div
                        initial={{ opacity: 0 }}
                        animate={{ opacity: 1 }}
                        exit={{ opacity: 0 }}
                        className="container">
                        <AnimatePresence>
                            {
                                status.status === "failed" &&
                                <motion.div
                                    initial={{ opacity: 0 }}
                                    animate={{ opacity: 1 }}
                                    exit={{ opacity: 0 }}
                                    className="modal">
                                    <h1 className="error">{locales["typing-game-failed-title"]}</h1>
                                    <p>{locales["typing-game-failed-desc"]}</p>
                                </motion.div>
                            }
                        </AnimatePresence>
                        <AnimatePresence>
                            {
                                status.status === "won" &&
                                <motion.div
                                    initial={{ opacity: 0 }}
                                    animate={{ opacity: 1 }}
                                    exit={{ opacity: 0 }}
                                    className="modal">
                                    <h1 className="success">{locales["typing-game-success-title"]}</h1>
                                    <p>{locales["typing-game-success-desc"]}</p>
                                </motion.div>
                            }
                        </AnimatePresence>
                        <div className="header">
                            <div className="flex-row">
                                <PiCircuitry />
                                <h1>{locales["typing-game-title"]}</h1>
                            </div>
                            <p>{locales["typing-game-desc"]}</p>
                        </div>
                        <motion.div
                            initial="hidden"
                            animate="visible"
                            transition={{
                                staggerChildren: .1
                            }}
                            className="keys">
                            {
                                sequence.map((seq, i) => (
                                    <motion.div
                                        animate={
                                            sequence.indexOf(seq) === sequence.indexOf(sequence.find((key) => !key.pressed) || sequence[0]) ?
                                                keyControls : undefined
                                        }
                                        variants={{
                                            hidden: { opacity: 0, scale: 0 },
                                            visible: { opacity: 1, scale: 1 }
                                        }}
                                        key={i} className={`key ${seq.pressed ? "pressed" : (status.status === "failed" && status.failIdx === i) ? "failed" : ""}`}>
                                        <h1>{seq.value.toUpperCase()}</h1>
                                    </motion.div>
                                ))
                            }
                        </motion.div>
                        <div style={{
                            opacity: status.status === "idle" ? 1 : 0
                        }} className="timer">
                            <motion.div
                                initial={{ width: "100%" }}
                                animate={{ width: 0 }}

                                transition={{ duration: TIMER_DURATION, ease: "linear" }}
                                onAnimationComplete={() => {
                                    status.status === "idle" && setStatus({ status: "failed" })
                                }}
                                className="inside"></motion.div>
                        </div>
                    </motion.div>
                </div>
            }
        </AnimatePresence>
    )
}

export default Typinggame
