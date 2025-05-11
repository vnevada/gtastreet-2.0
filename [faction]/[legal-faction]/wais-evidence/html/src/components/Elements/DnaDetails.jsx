import { useState, useContext, useEffect } from "react";
import { Context } from "../Context";
import Navigator from '../Navigator';
import Header from './Header';
import Emit from "../Emit";

import { FaFolderPlus, FaCalendarAlt, FaUserTag, FaClipboard, FaLocationArrow   } from "react-icons/fa";
import { RiKnifeBloodFill } from "react-icons/ri";

const DnaDetails = () => {
    const { Config, archive, selectedAnalysesDetails, setSelectedAnalysesDetails } = useContext(Context);
    const Lang = Config.languages;
    const [analysesDetails, setAnalysesDetails] = useState({
        ["type"]: "bullet",
        ["creator"]: "John Doe",
        ["date"]: "2000-00-00 00:00",

        ["name"]: "John Doe",
        ["bone"]: "John Doe",
        ["adress"]: "John Doe",
        ["notes"]: "John Doe",
    });
    const [notChanged, setNotChanged] = useState({
        ["value"]: null,
        ["status"]: false,
    });

    useEffect(() => {
        if (selectedAnalysesDetails != null) {
            setAnalysesDetails(archive[selectedAnalysesDetails.id])
        }
    }, [archive, selectedAnalysesDetails])

    return (
        <>
            <Header />
            <div className="wrapper">
                <div className="left-wrapper"
                    style={{
                        padding: ".5vh"
                    }}
                >
                    <div className="archive-image">
                        <img src="../../public/images/radial.png" />
                        <img src="../../public/images/dna.png" />
                    </div>
                    <div className="archive-details">
                        <span>{Lang.analysesDetails}</span>
                        <div className="details-box">
                            <div className="details-left">
                                <FaFolderPlus id="icon" />
                                <span>{Lang.who_creator}</span>
                            </div>
                            <span>{analysesDetails.creator}</span>
                        </div>
                        <div className="details-box">
                            <div className="details-left">
                                <FaCalendarAlt id="icon" />
                                <span>{Lang.archive_date}</span>
                            </div>
                            <span>{new Date(analysesDetails.date).toLocaleDateString()}</span>
                        </div>
                        <div className="details-box">
                            <div className="details-left">
                                <FaUserTag id="icon" />
                                <span>{Lang.archive_name2}</span>
                            </div>
                            <span>{analysesDetails.name}</span>
                        </div>
                        <div className="details-box">
                            <div className="details-left">
                                <RiKnifeBloodFill id="icon" />
                                <span>{Lang.archive_bone}</span>
                            </div>
                            <span>{analysesDetails.bone}</span>
                        </div>
                        <div className="details-box">
                            <div className="details-left">
                                <FaLocationArrow  id="icon" />
                                <span>{Lang.archive_adress}</span>
                            </div>
                            <span>{analysesDetails.adress}</span>
                        </div>
                        <div className="details-box note">
                            <div className="details-left">
                                <FaClipboard id="icon" />
                                <span>{Lang.archive_note}</span>
                            </div>
                            <textarea value={notChanged.status ? notChanged.value : analysesDetails.notes}
                                maxLength={128}
                                onChange={(e) => {
                                    setNotChanged({
                                        value: e.target.value,
                                        status: true
                                    })
                                }}
                            ></textarea>
                        </div>
                        <div className="buttons"
                            style={{
                                gap: "1vh"
                            }}
                        >
                            <div className={`button ${notChanged.status ? "" : "block"}`}
                                style={{
                                    cursor: notChanged.status ? "pointer" : "not-allowed",
                                    pointerEvents: notChanged.status ? "all" : "none",
                                }}
                                onClick={() => {
                                    Emit('updateArchive', {
                                        id: selectedAnalysesDetails.id,
                                        notes: notChanged.value,
                                    }, () => {})
                                }}
                            >
                                <span>{Lang.archive_update}</span>
                                <div className="button-shadow"></div>
                            </div>
                            <div className="buttons row">
                                <div className="button"
                                    onClick={() => {
                                        setSelectedAnalysesDetails(null)
                                    }}
                                >
                                    <span>{Lang.back_to_archive}</span>
                                    <div className="button-shadow"></div>
                                </div>
                                <div className="button red"
                                    onClick={() => {
                                        Emit('deleteArchive', {
                                            id: selectedAnalysesDetails.id,
                                        }, () => {
                                            setSelectedAnalysesDetails(null)
                                        })
                                    }}
                                >
                                    <span>{Lang.archive_delete}</span>
                                    <div className="button-shadow"></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <Navigator />
            </div>
        </>
    )
}

export default DnaDetails;