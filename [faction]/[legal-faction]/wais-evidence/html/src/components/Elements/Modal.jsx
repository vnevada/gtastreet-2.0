import { useState, useEffect, useContext } from "react";
import { Context } from "../Context";
import Emit from "../Emit";

const Modal = () => {
    const { Config, editeEvidenceID, setEditeEvidenceID } = useContext(Context);
    const Lang = Config.languages;
    const [newEvidenceID, setNewEvidenceID] = useState(null);

    const formatLang = (Lang, Value) => {
        return Lang.replace("%s", Value);
    }

    return (
        <div className="modal-container">
            <div className="modal">
                <div className="modal-header">
                    <span>{Lang.change_evidence_id}</span>
                    <span>{formatLang(Lang.change_evidence_description, editeEvidenceID)}</span>
                </div>
                <div className="modal-input">
                    <div className="search-icon">
                        <img src="../../public/images/archive.png" />
                    </div>
                    <input type="number" min={0} placeholder="#?????" 
                        onChange={(e) => setNewEvidenceID(e.target.value >= 0 ? e.target.value : null)}
                    />
                </div>
                <div className="buttons row">
                    <div className="button red"
                        onClick={() => setEditeEvidenceID(null)}
                    >
                        <span>{Lang.cancel}</span>
                        <div className="button-shadow"></div>
                    </div>

                    <div className="button"
                        onClick={() => {
                            Emit('changeEvidenceID', { 
                                id: editeEvidenceID, 
                                newID: newEvidenceID,
                            }, (changed) => {
                                if (changed) {
                                    setEditeEvidenceID(null);
                                }
                            })
                        }}
                    >
                        <span>{Lang.change_id}</span>
                        <div className="button-shadow"></div>
                    </div>
                </div>
            </div>
        </div>
    )
}

export default Modal;