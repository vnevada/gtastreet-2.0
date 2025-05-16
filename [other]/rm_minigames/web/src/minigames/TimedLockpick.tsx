import { useEffect, useRef, useState } from "react";
import { motion, useAnimationControls } from "framer-motion";
import { PromptProps } from "../vite-env";

const TimedLockpick = ({ lockSpeed = 200 }: { lockSpeed: number }) => {
    const [pickAngle, setPickAngle] = useState(0)
    const [key, setKey] = useState<"idle" | "unlocked" | "failed">("idle");
    const [progress, setProgress] = useState(1)
    const [prompt, setPrompt] = useState<PromptProps>({
        spinning: true,
        success: false,
        damage: false
    });
    const [spinSpeed, setSpinSpeed] = useState(5)
    const circleControls = useAnimationControls()
    const indicatorRef = useRef(null)

    useEffect(() => {
        const onMessage = (e: MessageEvent) => {
            const data = e.data;
            switch (data.type) {
                case "Start":
                    setKey("idle")
                    setPickAngle(0)
                    setProgress(50)
                    setPrompt({
                        spinning: true,
                        success: false,
                        damage: false
                    })
                    break;
            }
        }

        window.addEventListener("message", onMessage)

        return () => {
            window.removeEventListener("message", onMessage)
        }
    }, [])

    useEffect(() => {
        if (!prompt.spinning && prompt.success)
            setTimeout(() => {
                setPickAngle(195)
            }, 500)

        if (prompt.spinning && !prompt.success)
            setTimeout(() => {
                if (pickAngle <= 360) {
                    setPickAngle(pickAngle + 1)
                } else {
                    setPickAngle(0)
                }
            }, spinSpeed)

        const onKeyDown = (e: KeyboardEvent) => {
            if (e.key === " ") {
                if (prompt.success || prompt.damage) return;
                const success = pickAngle >= 165 && pickAngle <= 190
                if (success) {
                    setPrompt({
                        spinning: false,
                        success: pickAngle >= 165 && pickAngle <= 190
                    })
                    setProgress(progress + 10)
                }

                else {
                    setPrompt({
                        spinning: false,
                        damage: true
                    })
                    setProgress(progress - 10)

                }
                circleControls.start({
                    scale: [1, 1.1, 1],
                    transition: {
                        ease: "linear",
                        duration: .25,
                    }
                })
                setSpinSpeed(Math.floor(Math.random() * 5) + 1)

            }
        }

        if (prompt.success || prompt.damage) {
            setTimeout(() => {
                setPrompt({
                    spinning: true,
                    success: false
                })
            }, 500)
        }

        window.addEventListener("keydown", onKeyDown)

        return () => {
            window.removeEventListener("keydown", onKeyDown)
        }

    }, [prompt, pickAngle, spinSpeed])


    useEffect(() => {

        if (key !== "idle") return () => { }
        if (!prompt.spinning) return () => { }

        let timeout: number;
        if (progress >= 100) {
            window.postMessage({
                type: "UnloadMinigame",
                url: "timedLockpickStatus",
                props: {
                    success: true
                }
            }, "*")
        }
        if (progress <= 0) {
            window.postMessage({
                type: "UnloadMinigame",
                url: "timedLockpickStatus",
                props: {
                    success: false
                }
            }, "*")
        }
        timeout = setTimeout(() => {
            setProgress(progress + 1)
        }, lockSpeed)

        return () => {
            clearTimeout(timeout)
        }
    }, [progress, key, prompt])

    return (
        key === "idle" &&
        <div className="lock" id="lock">
            <svg style={{
                color: prompt.success ? "#57E06B" : prompt.damage ? "#e05757" : "white"
            }} className="keyArea" width="76" height="28" viewBox="0 0 76 28" color="white" xmlns="http://www.w3.org/2000/svg">
                <path d="M75.8129 4.91654C50.9926 -1.69207 24.8061 -1.33202 0.0984497 5.95761L6.32894 27.6377C27.0853 21.5138 49.084 21.2113 69.9349 26.7631L75.8129 4.91654Z" fill="currentcolor" />
            </svg>
            <motion.svg animate={circleControls} className="circle" width="283" height="277" viewBox="0 0 283 277" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M98.5444 0.677647C66.3359 10.9396 38.8652 32.393 21.1045 61.1551C3.34376 89.9171 -3.53343 124.087 1.71764 157.481C6.96872 190.874 24.0011 221.284 49.732 243.207C75.4628 265.13 108.192 277.118 141.996 276.999C175.799 276.881 208.444 264.665 234.02 242.562C259.597 220.459 276.416 189.93 281.433 156.501C286.45 123.072 279.334 88.9505 261.372 60.3136C243.41 31.6767 215.79 10.4161 183.51 0.380072L179.002 14.8796C207.818 23.8387 232.474 42.8178 248.509 68.3817C264.543 93.9456 270.896 124.405 266.417 154.247C261.938 184.09 246.924 211.342 224.092 231.073C201.26 250.804 172.119 261.709 141.942 261.815C111.766 261.921 82.5492 251.22 59.5795 231.649C36.6097 212.079 21.4051 184.932 16.7175 155.122C12.0299 125.312 18.1691 94.8085 34.024 69.1329C49.8788 43.4573 74.4016 24.306 103.154 15.1453L98.5444 0.677647Z" fill="white" fill-opacity="0.4" />
            </motion.svg>


            <div className="key">
                <motion.div initial={{ height: 1 }} animate={{ height: `${progress}%` }} transition={{ delay: prompt.success ? .2 : 0, ease: "linear" }} className="bar"></motion.div>
                <motion.div style={{ height: (prompt.success || prompt.damage) ? `${progress}%` : 0 }} ref={indicatorRef} transition={{ delay: prompt.damage ? .5 : 0 }} className="indicator"></motion.div>
            </div>
            <div className="pick" style={{
                transform: `rotate(${pickAngle}deg)`
            }}>
                <svg width="10" height="34" viewBox="0 0 10 34" color="white" xmlns="http://www.w3.org/2000/svg">
                    <path d="M0 34H10L6 23V0H4V23L0 34Z" fill="currentcolor" />
                </svg>
            </div>
        </div>
    )
}

export default TimedLockpick
