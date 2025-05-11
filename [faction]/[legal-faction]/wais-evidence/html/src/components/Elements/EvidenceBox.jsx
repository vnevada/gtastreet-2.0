import { useContext } from "react";
import { Context } from "../Context";
import { MdEditSquare } from "react-icons/md";

const EvidenceBox = ({id, etype, anaylsed, processing, proccessingValue, selected}) => {
    const { Config, setBeginAnalysesID, setEditeEvidenceID } = useContext(Context);
    const Lang = Config.languages;

    return (
        <div className={`evidence-box ${selected ? "active" : ""}`} 
            onClick={() => {
                (!processing && !anaylsed) && setBeginAnalysesID(id);
            }}
            key={"box-" + id}
        >
            <div className="evidence-informations">
                <div className="evidence-image">
                    <img src={`../../../public/images/${etype}.png`} />
                </div>
                <div className="evidence-text-box">
                    <span>{Lang.evidence_id}</span>
                    <span
                        onClick={(e) => setEditeEvidenceID(id)}
                    >#{id}
                        {
                            !processing && !anaylsed && (
                                <MdEditSquare id="icon" />
                            )
                        }
                    </span>
                </div>
                <div className="evidence-text-box">
                    <span>{Lang.evidence_type}</span>
                    <span style={{
                        color: '#4897e0',
                        textTransform: 'uppercase'
                    }}>{etype}</span>
                </div>
                <div className="evidence-text-box">
                    <span>{Lang.evidence_analysed}</span>
                    <span
                        style={{
                            color: processing ? '#64BDD0' : anaylsed ? '#94D064' : '#FF5151'
                        }}
                    >{processing ? (proccessingValue + '%') : anaylsed ? "Yes" : Lang.no}</span>
                </div>
            </div>
            {/* {
                processing && (
                    <div className="evidence-processing">
                        <div className="evidence-progressbar">
                            <div className="evidence-progressbar-fill"
                                style={{
                                    width: `${proccessingValue}%`
                                }}
                            ></div>
                        </div>
                    </div>
                )
            } */}
        </div>
    )
}

export default EvidenceBox;