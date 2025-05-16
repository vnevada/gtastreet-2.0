import { useEffect, useState } from "react"

const Fingerprint = ({ type }: { type: "intro" | "success" | "fail" }) => {

    const [gifLoaded, setGifLoaded] = useState(false)
    
    useEffect(() => {
        if (gifLoaded) {
            setTimeout(() => {
                window.postMessage({type: "UnloadMinigame"}, "*")
            }, type === "intro" ? 3500 : 3000)
        }
    }, [gifLoaded])

    return (
        <img onLoad={_ => setGifLoaded(true)} className="fingerprintGif" src={`./fingerprint/retro_${type}.gif`} alt="" />
    )
}

export default Fingerprint;