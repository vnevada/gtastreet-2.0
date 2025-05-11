import { useMemo, useContext } from "react";
import { Context } from "./Context";
import Navigator from './Navigator';
import Header from './Elements/Header';
import EvidenceBox from './Elements/EvidenceBox';

import { AiOutlineUser } from "react-icons/ai";
import { PiBagSimple } from "react-icons/pi";

const Proccessing = () => {
    const { Config, player, setActiveCategory, processingAnalyses } = useContext(Context);
    const Lang = Config.languages;
    const Player = player;

    const buildAnalyses = useMemo(() => {
        return Object.keys(processingAnalyses).map((key) => {
            const analysis = processingAnalyses[key];
            return (
                <EvidenceBox key={key} id={key} etype={analysis.type} analysed={false} processing={true} proccessingValue={analysis.value} selected={false} />
            )
        });
    }, [processingAnalyses])

    return (
        <>
            <Header />
            <div className="wrapper">
                <div className="left-wrapper">
                    <div className="evidence-list">
                        {buildAnalyses}
                    </div>
                    <div className="player-stuff">
                        <span>{Lang.information_about_you}</span>
                        <div className="player-informations">
                            <div className="pi-box">
                                <AiOutlineUser  id='icon'/>
                                <div className="pib-texts">
                                    <span>{Lang.information_name}</span>
                                    <span>{Player.name}</span>
                                </div>
                            </div>
                            <div className="pi-box">
                                <PiBagSimple  id='icon'/>
                                <div className="pib-texts">
                                    <span>{Lang.information_rank}</span>
                                    <span>{Player.grade}</span>
                                </div>
                            </div>
                        </div>
                        <div className="button"
                            onClick={(e) => {
                                setActiveCategory("archive");
                            }}
                        >
                            <span>{Lang.go_archive}</span>
                            <div className="button-shadow"></div>
                        </div>
                    </div>
                </div>
                <Navigator />
            </div>
        </>
    )
}

export default Proccessing;