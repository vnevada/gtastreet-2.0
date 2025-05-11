import { useMemo, useContext, useEffect } from 'react';
import { Context } from './Context';
import Navigator from './Navigator';
import Header from './Elements/Header';
import EvidenceBox from './Elements/EvidenceBox';
import Emit from './Emit';

import { AiOutlineUser } from "react-icons/ai";
import { PiBagSimple } from "react-icons/pi";

const Analyses = ()  => {
    const { Config, player, analyses, beginAnalysesID, useMetaData } = useContext(Context);
    const Lang = Config.languages;
    const Player = player;

    const buildAnalyses = useMemo(() => {
        return Object.keys(analyses).map((key) => {
            const analysis = useMetaData ? analyses[key].meta : analyses[key];
            if (analysis.proccessing || analysis.busy) return null;
            return (
                <EvidenceBox key={key} id={analysis.evidence_id} etype={analysis.type} analysed={false} processing={false} proccessingValue={0} selected={key == beginAnalysesID ? true : false} />
            )
        });
    }, [analyses, beginAnalysesID])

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
                            style={{
                                cursor: beginAnalysesID == null ? "not-allowed" : "pointer",
                                pointerEvents: beginAnalysesID == null ? "none" : "auto",
                            }}
                            onClick={(e) => 
                                Emit('startAnalyzing', {
                                    id: beginAnalysesID,
                                    time: new Date().getTime()
                                }, () => {

                                })
                            }
                        >
                            <span>{Lang.begin}</span>
                            <div className="button-shadow"></div>
                        </div>
                    </div>
                </div>
                <Navigator />
            </div>
        </>
    )
}

export default Analyses;