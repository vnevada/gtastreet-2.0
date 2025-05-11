import { useState, useContext } from "react";
import { Context } from "../Context";

const ArchiveBox = ({id, creator, status, type}) => {
    const { Config, setSelectedAnalysesDetails } = useContext(Context);
    const Lang = Config.languages;

    return (
        <div className={`evidence-box`}
            key={`archive-${id}`}
            onClick={(e) => setSelectedAnalysesDetails({
                id: id,
                type: type,
            })}
        >
            <div className="evidence-informations">
                <div className="evidence-image">
                    <img src={`../../../public/images/archive.png`} />
                </div>
                <div className="evidence-text-box">
                    <span>{Lang.who_creator}</span>
                        <span>{creator}</span>
                </div>
                <div className="evidence-text-box">
                    <span>{Lang.archive_status}</span>
                    <span
                        style={{
                            color: status === "Solved" ? "#94D064" : status === "Process" ? "#64BDD0" : "#FFA500"
                        }}
                    >{ status === "Solved" ? Lang.arcihve_solved : status === "Process" ? Lang.archive_proccess : "nan?"}</span>
                </div>
                <div className="evidence-text-box">
                    <span>{Lang.arcihve_number}</span>
                    <span>#{id}</span>
                </div>
            </div>
        </div>
    )
}

export default ArchiveBox;