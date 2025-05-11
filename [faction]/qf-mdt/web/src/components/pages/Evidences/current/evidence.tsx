import { useState } from "react"
import SingleModal from "../../../Modals/SingleModal"
import TitleBlock from "../../../TitleBlock"
import './evidence.scss'
import '../../../color_settings.scss'
import { useLocaleState } from "../../../../state/locale"
import { fetchNui } from "../../../../utils/fetchNui"
import { usePlayerDataState } from "../../../../state/playerData"
import { useBlockSettingsState } from "../../../../state/blocksettings"


const EvidenceData: React.FC<{data: any, refresh: () => void}> = ({data, refresh}) => {
    const [imagePreview, setImagePreview] = useState<boolean>(false)
    const Locale = useLocaleState()
    const blockFunctions = useBlockSettingsState()
    const playerData = usePlayerDataState()


    const imagePreviewed = (data: string) => {
        if(data.includes('.png') || data.includes('.jpg') || data.includes('.jpeg') || data.includes('.gif')){
            setImagePreview(true)
            setTimeout(() => {
                const imager = document.getElementById('image_viewer')
                if( imager ){ imager.innerHTML = '<img src="'+data+'">' }
            }, 50);
        } else if (data.includes('.mp4') || data.includes('.mov')){
            setImagePreview(true)
            setTimeout(() => {
                const imager = document.getElementById('image_viewer')
                if( imager ){ imager.innerHTML = '<video src="'+data+'" controls>' }
            }, 50);
        }
    }

    const deleteEvidence = (warrant: string) => {
        fetchNui('deleteEvidence', warrant)
    }

    return (
        <>
        {imagePreview && <div className="image-viewer" id="image_viewer" onClick={() => setImagePreview(false)}></div>}

        <div className="evidencecontainer" id="evidenceshower">
            <TitleBlock text={Locale['EVIDENCE_CASE'] + data.id}/>
            <div className="evidence_creator">
                <div className="first_arg">
                    <span>{Locale['EVIDENCE_TITLE']}</span>
                    <input id="evidence_creator_input_title" type="text" placeholder={Locale['EVIDENCE_TITLE']+"..."} value={data.title} disabled></input>
                </div>

                <div className="second_arg">
                    <span>{Locale['EVIDENCE_DESCRIPTION']}</span>
                    <textarea id="evidence_creator_input_description" placeholder={Locale['EVIDENCE_DESCRIPTION']+"..."} value={data.subtitle} disabled></textarea>
                </div>

                <div className="third_arg">
                    <span>{Locale['EVIDENCE_OFFICERS_INVOLVED']}</span>
                    <div className="evidence_creator_officers_involved" id="officers_involved2">
                        {data.officer_involved.map((value: any, index: number) => (
                            <div key={index} className="officer_involved"><span>{value}</span></div>
                        ))}
                    </div>
                </div>

                <div className="fourth_arg">
                    <span>{Locale['EVIDENCE_CITIZEN_INVOLVED']}</span>
                    <div className="evidence_creator_citizen_involved" id="citizens_involved2">
                        {data.citizen_involved.map((value: any, index: number) => (
                            <div key={index} className="citizen_involved"><span>{value}</span></div>
                        ))}
                    </div>
                </div>

                <div className="fifth_arg">
                    <span>{Locale['EVIDENCE_ATTACHMENTS']}</span>
                    <div className="evidence_creator_images" id="images_included2">
                        {data.images.length < 1 &&
                            <>
                                <img src="https://media.discordapp.net/attachments/1213654812520878190/1213654876803047514/no_image.png?ex=65f6432f&is=65e3ce2f&hm=9202e3674ce69564fc1b2b693f93e5b36739aac60113f9cf76e941ad8fc8f06f&=&format=webp&quality=lossless" />
                            </>
                        }

                        {data.images.map((value: any, index: number) => (
                            <img key={index} src={value} onClick={() => imagePreviewed(value)}></img>
                            // <div key={index} className="image_button" onClick={() => imagePreviewed(value)}><span>{Locale['EVIDENCE_ATTACHMENT']+" "+index+" "+Locale['EVIDENCE_CLICK_TO_PREV']}</span></div>
                        ))}
                    </div>
                </div>

                {(playerData && blockFunctions && playerData.job.grade >= blockFunctions.functionAccess ) &&
                    <div className="delete_btn" onClick={() => deleteEvidence(data.id)}><div className="btn">{Locale['DELETE']}</div></div>
                }
            </div>



        </div>
        </>
    )
}

export default EvidenceData