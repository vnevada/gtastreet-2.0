import React, { useRef } from "react";
import "./Modal.scss"
import "../color_settings.scss"
import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { faX } from "@fortawesome/free-solid-svg-icons";
import { DoubleModalEditT } from "../../types/modal";

const DoubleModalEdit: React.FC<DoubleModalEditT> = ({label, onSubmit, onDelete, onCancel, firstPlaceholder, secondPlaceholder, submitLabel, deleteLabel, inputdata1, inputdata2}) => {
    
    const firstRef = useRef<HTMLInputElement>(null)
    const secondRef = useRef<HTMLTextAreaElement>(null)
    
    const submit = () => {
        if (!firstRef.current) return;
        if (!secondRef.current) return;
        const firstValue: string = firstRef.current.value
        const secondValue: string = secondRef.current.value
        if (!firstValue || !secondValue) return;
        onSubmit(firstValue, secondValue)
        firstRef.current.value = ""
        secondRef.current.value = ""
    }

    return (
        <>
            <div className="background" onClick={() => onCancel()}></div>
            <div className="modal-container">
                <div className="modal-header">
                    <div className="modal-label">
                        {label}
                    </div>
                    <div className="modal-close" onClick={() => onCancel()}>
                        <FontAwesomeIcon icon={faX}/>
                    </div>
                </div>
                <div className="modal-content">
                    <input placeholder={firstPlaceholder} ref={firstRef} defaultValue={inputdata1}/>
                    <textarea placeholder={secondPlaceholder} ref={secondRef} defaultValue={inputdata2}>

                    </textarea>
                </div>
                <div className="modal-footer">
                    <div className="btn" onClick={() => submit()}>
                        {submitLabel}
                    </div>
                    <div className="btn delete" onClick={() => onDelete()}>
                        {deleteLabel}
                    </div>
                </div>
            </div>
        </>
    )
}

export default DoubleModalEdit