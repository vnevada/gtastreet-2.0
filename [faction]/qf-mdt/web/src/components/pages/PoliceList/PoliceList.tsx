import React, { useEffect, useRef, useState } from "react";
import { usePoliceListState } from "../../../state/policeList";
import { debugData } from "../../../utils/debugData";
import "./PoliceList.scss"
import '../../color_settings.scss'
import TitleBlock from "../../TitleBlock";
import { usePlayerDataState } from "../../../state/playerData";
import { fetchNui } from "../../../utils/fetchNui";
import { useLocaleState } from "../../../state/locale";
import { useBlockSettingsState } from "../../../state/blocksettings";
import { useNuiEvent } from "../../../hooks/useNuiEvent";
import { useTariff } from "../../../state/tariff";


debugData([
    {
        action: 'setPoliceList',
        data: [

            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '1',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
            {
                id: 1,
                badge: "[01]",
                firstname: "Chris",
                lastname: "Frog",
                status: "Dostępny",
                user_job_label: 'LSPD',
                user_grade: "Szef Policji",
                hours: 3,
                user_radio: '2',
            },
        ]
    }
])

const PoliceList: React.FC = () => {
    const Locale = useLocaleState()

    const policeList = usePoliceListState()
    const playerData = usePlayerDataState()
    const blockFunctions = useBlockSettingsState()

    const [lastClicked, setLastClicked] = useState<boolean>(false)

    const kickFromDuty = (id: number) => {
        fetchNui('kickFromDuty', {id})
    }

    const resetHours = (id: number) => {
        if(lastClicked){return}
        fetchNui('resetHours', {id})
        setLastClicked(true)

        setTimeout(() => {
            setLastClicked(false)
        }, 5000);
    }
    

    const getHours = (time: number) => {
        var hours = Math.floor(time / 3600);
        var minutes = Math.floor((time - (hours * 3600)) / 60);
        var seconds = time - (hours * 3600) - (minutes * 60);

        var h1 = '00'
        var m1 = '00'
        var s1 = '00'

        if (hours < 10) { h1 = "0" + hours; } else { h1 = ''+hours}
        if (minutes < 10) { m1 = "0" + minutes; } else { m1 = ''+minutes}
        if (seconds < 10) { s1 = "0" + seconds; } else { s1 = ''+seconds}

        var string = ''

        if(hours > 0){
            string = h1 + ':' + m1 + ':' + s1
        } else if (minutes > 0){
            string = m1 + ':' + s1
        } else {
            string = s1
        }

        return string;
    }


    return (
        <div className="policelist-container">
            <div className="policelist">
                <TitleBlock text={Locale['POLICELIST']}/>
                <div className="container">
                    <div className="policelist-header">
                        <div className="min-data">{Locale['POLICELIST_BADGE']}</div>
                        {blockFunctions?.showHours && <div className="min-data">{Locale['POLICELIST_HOURS']}</div>}
                        <div>{Locale['POLICELIST_OFFICER']}</div>
                        <div>{Locale['POLICELIST_GRADE']}</div>
                        <div>{Locale['POLICELIST_STATUS']}</div>
                        {blockFunctions?.ShowRadio && <div className="min-data">{Locale['POLICELIST_RADIO']}</div>}
                        {(playerData && blockFunctions && playerData.job.grade >= blockFunctions.functionAccess) && <div>{Locale['POLICELIST_ACTIONS']}</div>}
                    </div>

                    <div className="policelist-results">
                        {policeList.map((value, index) => (
                            <>
                                <div className="officer" key={index}>
                                    <div className="min-data">{value.badge}</div>
                                    {blockFunctions?.showHours && <div className="min-data">{value.hours}</div>}
                                    <div>{value.firstname} {value.lastname}</div>
                                    <div><div><span>{value.user_grade}</span> {blockFunctions?.OneJob && <span>[{value.user_job_label}]</span>}</div></div>
                                    <div>{value.status}</div>
                                    {blockFunctions?.ShowRadio && <div className="min-data">{value.user_radio}</div>}
                                    {(playerData && blockFunctions && playerData.job.grade >= blockFunctions.functionAccess) && 
                                        <>
                                            <div className="officer_buttons">
                                                {blockFunctions?.showHours && <div onClick={() => resetHours(value.id)}>{Locale['POLICELIST_RESET_HOURS']}</div>}
                                                <div onClick={() => kickFromDuty(value.id)}>{Locale['POLICELIST_KICK_FROM_DUTY']}</div>
                                            </div>
                                        </>
                                    }
                                </div>
                            </>
                        ))}
                    </div>
                </div>
            </div>
        </div>
    )
}

export default PoliceList