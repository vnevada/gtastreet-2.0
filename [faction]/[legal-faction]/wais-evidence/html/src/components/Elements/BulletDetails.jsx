import { useState, useContext, useEffect } from "react";
import { Context } from "../Context";
import Navigator from '../Navigator';
import Header from './Header';
import Emit from "../Emit";

import { FaFolderPlus, FaCalendarAlt, FaUserTag, FaClipboard  } from "react-icons/fa";
import { LuFileSearch } from "react-icons/lu";
import { BsCrosshair2 } from "react-icons/bs";
import { PiBarcode } from "react-icons/pi";

const BulletDetails = () => {
    const { Config, archive, selectedAnalysesDetails, setSelectedAnalysesDetails } = useContext(Context);
    const Lang = Config.languages;
    const [analysesDetails, setAnalysesDetails] = useState({
        ["type"]: "bullet",
        ["creator"]: "John Doe",

        ["date"]: "2000-00-00 00:00",
        ["name"]: "John Doe",
        ["weapon"]: "John Doe",
        ["serie"]: "John Doe",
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
                        <img src="../../public/images/bullet.png" />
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
                        {/* <div className="details-box">
                            <div className="details-left">
                                <LuFileSearch id="icon" />
                                <span>{Lang.archive_typeof}</span>
                            </div>
                            <span>{analysesDetails.type}</span>
                        </div> */}
                        <div className="details-box">
                            <div className="details-left">
                                <FaUserTag id="icon" />
                                <span>{Lang.archive_name}</span>
                            </div>
                            <span>{analysesDetails.name}</span>
                        </div>
                        <div className="details-box">
                            <div className="details-left">
                                <BsCrosshair2 id="icon" />
                                <span>{Lang.archive_gunname}</span>
                            </div>
                            <span>{analysesDetails.weapon}</span>
                        </div>
                        <div className="details-box">
                            <div className="details-left">
                                <PiBarcode id="icon" />
                                <span>{Lang.archive_gunserial}</span>
                            </div>
                            <span>{analysesDetails.serie}</span>
                        </div>
                        <div className="details-box note">
                            <div className="details-left">
                                <FaClipboard id="icon" />
                                <span>{Lang.archive_note}</span>
                            </div>
                            <textarea value={notChanged.status ? notChanged.value : analysesDetails.notes}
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

export default BulletDetails;