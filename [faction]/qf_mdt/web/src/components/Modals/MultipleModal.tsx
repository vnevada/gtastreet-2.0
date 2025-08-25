import React from "react";
import "./Modal.scss"
import "../color_settings.scss"
import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { faX } from "@fortawesome/free-solid-svg-icons";
import { MultipleModalT } from "../../types/modal";

const MultipleModal: React.FC<MultipleModalT> = (data) => {

    const edit = () => {
        data.onEdit(data.extraData)
    };

    const del = () => {
        data.onDelete(data.extraData)
    }

    return (
        <>
            <div className="background" onClick={() => data.onCancel()}></div>
            <div className="modal-container mul-modal">
                <div className="modal-header">
                    <div className="modal-label">
                        {data.label}
                    </div>
                    <div className="modal-close" onClick={() => data.onCancel()}>
                        <FontAwesomeIcon icon={faX}/>
                    </div>
                </div>
                <div className="modal-footer">
                    <div className="btn" onClick={() => edit()}>
                        {data.editLabel}
                    </div>
                    <div className="btn" onClick={() => del()}>
                        {data.deleteLabel}
                    </div>
                    <div className="btn" onClick={() => data.onCancel()}>
                        {data.cancelLabel}
                    </div>
                </div>
            </div>
        </>
    )
}

export default MultipleModal