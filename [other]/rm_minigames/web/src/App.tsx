import "./assets/css/style.min.css";
import { useEffect, useState } from "react"
import Typinggame from "./minigames/Typinggame";
import CombinationLock from "./minigames/Combinationlock";
import TimedLockpick from "./minigames/TimedLockpick";
import AngledLockpick from "./minigames/AngledLockpick";
import TimedAction from "./minigames/TimedAction";
import QuicktimeEvent from "./minigames/QuicktimeEvent";
import ButtonMashing from "./minigames/ButtonMashing";
import Fingerprint from "./minigames/Fingerprint"
import TimedButton from "./minigames/TimedButton";
import CircleClick from "./minigames/CircleClick";
import MemoryGame from "./minigames/MemoryGame";
import TimedBar from "./minigames/TimedBar";
import MultipleLockpick from "./minigames/MultipleLockpick";

export const playAudio = (source: string) => {
    const audio = new Audio(source);
    audio.volume = .2;
    audio.play();
}

const App = () => {
    const [locales, setLocales] = useState({})

    const Minigames = {
        typinggame: Typinggame,
        combinationlock: CombinationLock,
        timedlockpick: TimedLockpick,
        angledlockpick: AngledLockpick,
        timedaction: TimedAction,
        quicktimeevent: QuicktimeEvent,
        buttonmashing: ButtonMashing,
        fingerprint: Fingerprint,
        timedButton: TimedButton,
        circleClick: CircleClick,
        memoryGame: MemoryGame,
        timedBar: TimedBar,
        multipleLockpick: MultipleLockpick
    }

    type Minigame = keyof typeof Minigames;

    interface IMinigame {
        name: Minigame,
        props: any
    }

    const [currentMinigame, setCurrentMinigame] = useState<IMinigame | null>()
    const MinigameComponent = currentMinigame ? Minigames[currentMinigame.name] : null

    useEffect(() => {
        if (Object.keys(locales).length === 0)
            fetch("https://rm_minigames/getLocales", {
                method: "POST"
            }).then(async res => {
                const data = await res.json()
                setLocales(data)
            })
    }, [locales])

    useEffect(() => {
        const onKeyDown = (e: KeyboardEvent) => {
            if (e.key === "Escape" || e.key === "Backspace") {
                setCurrentMinigame(null);
                fetch(`https://rm_minigames/exitGame`, {
                    method: "POST",
                    body: JSON.stringify({})
                })
            }
        }

        const onMessage = (e: MessageEvent) => {
            const data = e.data;
            switch (data.type) {
                case "LoadMinigame":
                    setCurrentMinigame(data.minigame)
                    break;
                case "UnloadMinigame":
                    setCurrentMinigame(null)
                    fetch(`https://rm_minigames/${data.url}`, {
                        method: "POST",
                        body: JSON.stringify(data.props)
                    })
                    break;
                default: break;
            }
        }

        window.addEventListener("message", onMessage)
        window.addEventListener("keydown", onKeyDown)

        return () => {
            window.removeEventListener("message", onMessage)
            window.removeEventListener("keydown", onKeyDown)
        }
    }, [])
    return (
        (MinigameComponent && locales) && <MinigameComponent locales={locales} {...currentMinigame!.props} />
    )
}

export default App
