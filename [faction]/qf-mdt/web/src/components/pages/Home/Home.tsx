import React, { useState, Dispatch, SetStateAction, useRef, useEffect } from "react";
import { usePlayerDataState } from "../../../state/playerData";
import './Home.scss'
import '../../color_settings.scss'
import { CitizenNote, VehicleNote } from "../../../types/notes";
import { useNuiEvent } from "../../../hooks/useNuiEvent";
import { debugData } from "../../../utils/debugData";
import TitleBlock from "../../TitleBlock";
import { fetchNui } from "../../../utils/fetchNui";
import { useNotes } from "../../../state/notes";
import { useLocaleState } from "../../../state/locale";
import { useBlockSettingsState } from "../../../state/blocksettings";
import { usePlayerHours, useSetPlayerHours } from "../../../state/playerhours";

debugData([
    {
        action: 'setLastNotes',
        data: {
            citizen: [
                {
                    name: 'Chris Frog',
                    date: 1677353352,
                    reason: "Przykładowy powód",
                    officer: "[01] Chris Frog"
                },
                {
                    name: 'Chris Frog',
                    date: 1677353352,
                    reason: "Przykładowy powód wad awd awd awdawdnaw dawi dawid niaw  dwa daw daw daw daw daw dawd awdaw daw da wda wdawddniawdnioawn idawni dawni danwidia ndi naiwdniad dwa daw daw daw daw daw daw da daw d",
                    officer: "[01] Chris Frog"
                },
                {
                    name: 'Chris Frog',
                    date: 1677353352,
                    reason: "Przykładowy powód",
                    officer: "[01] Chris Frog"
                },
                {
                    name: 'Chris Frog',
                    date: 1677353352,
                    reason: "Przykładowy powód",
                    officer: "[01] Chris Frog"
                },
                {
                    name: 'Chris Frog',
                    date: 1677353352,
                    reason: "Przykładowy powód",
                    officer: "[01] Chris Frog"
                },
                {
                    name: 'Chris Frog',
                    date: 1677353352,
                    reason: "Przykładowy powód",
                    officer: "[01] Chris Frog"
                },
                {
                    name: 'Chris Frog',
                    date: 1677353352,
                    reason: "Przykładowy powód",
                    officer: "[01] Chris Frog"
                },
                {
                    name: 'Chris Frog',
                    date: 1677353352,
                    reason: "Przykładowy powód",
                    officer: "[01] Chris Frog"
                },
                {
                    name: 'Chris Frog',
                    date: 1677353352,
                    reason: "Przykładowy powód",
                    officer: "[01] Chris Frog"
                },
                {
                    name: 'Chris Frog',
                    date: 1677353352,
                    reason: "Przykładowy powód",
                    officer: "[01] Chris Frog"
                },
                {
                    name: 'Chris Frog',
                    date: 1677353352,
                    reason: "Przykładowy powód",
                    officer: "[01] Chris Frog"
                },
                {
                    name: 'Chris Frog',
                    date: 1677353352,
                    reason: "Przykładowy powód",
                    officer: "[01] Chris Frog"
                },
            ],
            vehicles: [
                {
                    model: 'Warrener',
                    owner: "Chris Frog",
                    date: 1677353352,
                    plate: "XYZ 1234",
                    reason: "Przykładowy powód",
                    officer: "[01] Chris Frog"
                },
            ]
        }
    }
])

let currentTime: number = 0
let updateTime: number = 0
const Home: React.FC<{setHref: Dispatch<SetStateAction<string>>}> = ({setHref}) => {

    const playerData = usePlayerDataState()

    const Locale = useLocaleState()

    const [currentAction, setCurrentAction] = useState<string>('available')

    const actions = [
        {
            label: Locale['STATUS_AVAILABLE'],
            name: 'available'
        },
        {
            label: Locale['STATUS_NOAVAILABLE'],
            name: 'noavailable'
        },
        {
            label: Locale['STATUS_S2'],
            name: 's2'
        },
        {
            label: Locale['STATUS_S4'],
            name: 's4'
        },
        {
            label: Locale['STATUS_S5'],
            name: 's5'
        },
        {
            label: Locale['STATUS_S8'],
            name: 's8'
        },
    ]

    const setStatus = (s: string) => {
        setCurrentAction(s)
        fetchNui('setStatus', {status: s})
    }

    const [lastVehicleNotes, setVehicleNotes] = useState<VehicleNote[]>([])
    const [lastNotes, setNotes] = useState<CitizenNote[]>([])

    useNuiEvent<{
        citizen: CitizenNote[],
        vehicles: VehicleNote[]
    }>('setLastNotes', (data) => {
        setVehicleNotes(data.vehicles)
        setNotes(data.citizen)
    })

    const titleNote = useRef<HTMLInputElement>(null)
    const contentNote = useRef<HTMLTextAreaElement>(null)

    const [playerNotes, setPlayerNotes] = useNotes()

    const addNote = () => {
        if (!titleNote.current) return;
        if (!contentNote.current) return;
        const firstValue: string = titleNote.current.value
        const secondValue: string = contentNote.current.value
        if (!firstValue || !secondValue) return;
        fetchNui('addNote', {title: firstValue, content: secondValue})
        const tempNotes = playerNotes
        tempNotes.push({title: firstValue, content: secondValue, annid: 0})
        setPlayerNotes(tempNotes)
        titleNote.current.value = ""
        contentNote.current.value = ""
    }

    function formatTime(currentTime: number): string {
        let hours = Math.floor(currentTime / 3600);
        let minutes = Math.floor((currentTime % 3600) / 60);
        let seconds = currentTime % 60;

        let formattedHours = hours < 10 ? '0' + hours : hours;
        let formattedMinutes = minutes < 10 ? '0' + minutes : minutes;
        let formattedSeconds = seconds < 10 ? '0' + seconds : seconds;

        return `${formattedHours}:${formattedMinutes}:${formattedSeconds}`;
    }

    const blockSettings = useBlockSettingsState()
    const getPlayerData = usePlayerDataState()
    const [startedCounting, setStartedCounting] = useState<boolean>(false)
    const [updateCounting, setUpdateCounting] = useState<number>(0)

    useNuiEvent('resetPlayerHoursNow', () => {
        currentTime = 0
        updateTime = 0
    })

    useEffect(() => {
        if(!blockSettings?.showHours){return}

        if (getPlayerData && getPlayerData.job.onDuty) {
            if (!startedCounting) {
                if(currentTime == 0){
                    currentTime = parseFloat(getPlayerData.dutyTime) * 3600
                }

                setStartedCounting(true)
                setInterval(() => {
                    currentTime += 1
                    updateTime += 1
                    setUpdateCounting(currentTime)

                    if(updateTime == 600){
                        fetchNui('updatePlayerTimeCurrent', {value: updateTime}).catch((error: Error) => { })
                        updateTime = 0
                    }
                }, 1000);
            }
        } else {
            if (startedCounting) {
                setStartedCounting(false)
            }
        }
    }, [getPlayerData])


    return (
        <div className="home-container">
            <div className="home">
                <TitleBlock text={Locale['HOME_DUTY_STATUS']}/>
                <div className="self-container">
                    <div className="self_playerinfo">
                        <div className="self-name">
                            <div className="self-name-badge">{playerData?.badge || ''}</div>
                            <div className="self-name-name">{playerData?.firstname} {playerData?.lastname}</div>
                            <div className="self-name-grade">{playerData?.job.grade_label}</div>
                        </div>
                        <div className="self-hours">
                            <div>{formatTime(currentTime)}</div>
                        </div>
                    </div>
                    <div className="self-actions">
                        {actions.map((value, index) => (
                            <div className={"action-button " + (value.name == currentAction && "clicked")} key={index} onClick={() => setStatus(value.name)}>
                                {value.label}
                            </div>
                        ))}
                    </div>
                </div>

                <TitleBlock text={Locale['HOME_LAST_CIT_NOTES']}/>
                <div className="notes-container" style={{marginBottom: "14px"}}>
                    <div className="notes-header">
                        <span style={{width: "125px"}}>
                            {Locale['HOME_PERSONAL_DATA']}
                        </span>
                        <span style={{width: "103px"}}>
                            {Locale['HOME_NOTE_DATE']}
                        </span>
                        <span style={{width: "336px"}}>
                            {Locale['HOME_NOTE_REASON']}
                        </span>
                        <span style={{width: "125px"}}>
                            {Locale['HOME_NOTE_OFFICER']}
                        </span>
                    </div>
                    <div className="notes-notes">
                        <table>
                            {lastNotes.map((value, index) => (
                                <tr className="notes-row" key={index}>
                                    <td style={{width: "129px"}}>
                                        <span>{value.name}</span>
                                    </td>
                                    <td style={{width: "107px"}}>
                                        <span>{new Date(value.date * 1000).toLocaleString('pl-PL', { year: 'numeric', month: '2-digit', day: '2-digit', hour: '2-digit', minute:'2-digit', second:'2-digit'})}</span>
                                    </td>
                                    <td style={{width: "340px"}}>
                                        <span>{value.reason}</span>
                                    </td>
                                    <td style={{width: "129px"}}>
                                        <span>{value.officer}</span>
                                    </td>
                                </tr>
                            ))}
                        </table>
                    </div>
                </div>

                <TitleBlock text={Locale['HOME_LAST_VEH_NOTES']}/>
                <div className="notes-container vehicle-container">
                    <div className="notes-header">
                        <span style={{width: "86px"}}>
                            {Locale['HOME_CAR_MODEL']}
                        </span>
                        <span style={{width: "76px"}}>
                            {Locale['HOME_CAR_OWNER']}
                        </span>
                        <span style={{width: "103px"}}>
                            {Locale['HOME_NOTE_DATE']}
                        </span>
                        <span style={{width: "69px"}}>
                            {Locale['HOME_CAR_PLATE']}
                        </span>
                        <span style={{width: "263px"}}>
                            {Locale['HOME_NOTE_REASON']}
                        </span>
                        <span style={{width: "84px"}}>
                            {Locale['HOME_NOTE_OFFICER']}
                        </span>
                    </div>
                    <div className="notes-notes vehicle-notes">
                        <table>
                            {lastVehicleNotes.map((value, index) => (
                                <tr className="notes-row" key={index}>
                                    <td style={{width: "90px"}}>
                                        <span>{value.model}</span>
                                    </td>
                                    <td style={{width: "80px"}}>
                                        <span>{value.owner}</span>
                                    </td>
                                    <td style={{width: "107px"}}>
                                        <span>{new Date(value.date * 1000).toLocaleString('pl-PL', { year: 'numeric', month: '2-digit', day: '2-digit', hour: '2-digit', minute:'2-digit', second:'2-digit'})}</span>
                                    </td>
                                    <td style={{width: "73px"}}>
                                        <span>{value.plate}</span>
                                    </td>
                                    <td style={{width: "267px"}}>
                                        <span>{value.reason}</span>
                                    </td>
                                    <td style={{width: "88px"}}>
                                        <span>{value.officer}</span>
                                    </td>
                                </tr>
                            ))}
                        </table>
                    </div>
                </div>

            </div>
            <div className="notepad">
                <TitleBlock text={Locale['NOTEPAD']}/>
                <div className="notepad-container">
                    <input placeholder={Locale['NOTEPAD_NOTE_TITLE']} ref={titleNote}/>
                    <textarea placeholder={Locale['NOTEPAD_NOTE_ALL_NOTES']} ref={contentNote}></textarea>
                    <div className="buttons">
                        <div className="btn" onClick={() => setHref("notes")}>
                            {Locale['NOTEPAD_NOTE_ALL_NOTES']}
                        </div>
                        <div className="btn btn-blue" onClick={() => addNote()}>
                            {Locale['NOTEPAD_NOTE_ADD_NOTE']}
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
    )
}

export default Home