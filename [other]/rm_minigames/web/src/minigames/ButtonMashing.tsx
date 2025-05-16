import { useEffect, useState } from "react";
import { motion, useAnimationControls } from "framer-motion";

const ButtonMashing = ({ decayRate, incrementRate }: { decayRate: number, incrementRate: number }) => {
    const [buttonState, setButtonState] = useState(50)
    const [status, setStatus] = useState<"active" | "won" | "lost">("active")
    const barControls = useAnimationControls()

    useEffect(() => {
        const onKeydown = (e: KeyboardEvent) => {
            if (e.key === " ") {
                setButtonState(buttonState => Math.min(100, buttonState + incrementRate))
            }
        }

        const timeout = setTimeout(() => {
            setButtonState(buttonState => Math.max(0, buttonState - decayRate))
        }, 100)

        window.addEventListener("keyup", onKeydown)

        return () => {
            window.removeEventListener("keyup", onKeydown)
            clearTimeout(timeout)
        }
    }, [buttonState])

    return (
        <div className="wrapper centered" id="buttonMashing">
            <div className="key">SPACEBAR</div>
            <motion.div
                animate={barControls}
                className="bar" >
                <motion.div
                    animate={{ width: status === "active" ? `${buttonState}%` : status === "won" ? "100%" : "0%" }}
                    transition={{ duration: 0.1, ease: "linear" }}
                    onAnimationComplete={(def: { width: string }) => {
                        const width = Number(def.width.substring(0, def.width.length - 1))
                        if (width <= 0) {
                            setStatus("lost")
                            barControls.start({
                                x: [0, 10, 0, -10, 0, 10, 0, -10],
                                transition: { duration: .3 },
                                border: "1px solid red"
                            }).then(() => {
                                setTimeout(() => {
                                    window.postMessage({
                                        type: "UnloadMinigame",
                                        url: "timedLockpickStatus",
                                        props: {
                                            success: false
                                        }
                                    }, "*")
                                }, 500)
                            })
                        }
                        if (width >= 100) {
                            setStatus("won")
                            barControls.start({
                                scale: 1.1,
                                transition: { duration: .3 },
                                border: "1px solid green"
                            }).then(() => {
                                setTimeout(() => {
                                    window.postMessage({
                                        type: "UnloadMinigame",
                                        url: "timedLockpickStatus",
                                        props: {
                                            success: true
                                        }
                                    }, "*")
                                }, 500)
                            })
                        }
                    }}
                    className="inside"></motion.div>
            </motion.div>
        </div>
    )
}

export default ButtonMashing;