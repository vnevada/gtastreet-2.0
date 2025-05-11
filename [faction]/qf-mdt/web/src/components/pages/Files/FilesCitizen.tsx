import React, { useEffect, useRef, useState } from "react";
import './Files.scss'
import TitleBlock from "../../TitleBlock";
import { fetchNui } from "../../../utils/fetchNui";
import { isEnvBrowser } from "../../../utils/misc";
import { useNuiEvent } from "../../../hooks/useNuiEvent";
import CitizenData from "./current/citizen";
import { useLocaleState } from "../../../state/locale";
import { debugData } from "../../../utils/debugData";
import { useBlockSettingsState } from "../../../state/blocksettings";


const FilesCitizen: React.FC = () => {

    const Locale = useLocaleState()

    const [results, setResults] = useState<any[]>([])
    const [currentResult, setCurrentResult] = useState<any>(null)
    const search = useRef<HTMLInputElement>(null)
    const [searchCooldown, setCooldown] = useState<boolean>(false)
    const blockFunctions = useBlockSettingsState()
    // const [currentResult, setCurrentResult] = useState<any>({
    //     type: "citizen",
    //     identifier: "chawidahiwdnaiwd",
    //     firstname: "John",
    //     lastname: "Wood",
    //     dateofbirth: "03/03/2005",
    //     avatar: null,
    //     sex: "M",
    //     licenses: {
    //         "drive_bike": true,
    //         "drive": false,
    //         "drive_truck": true,
    //         "weapon": false,
    //     },
    //     tags: {
    //         "dangerous": false,
    //         "wanted": true
    //     },
    //     fines: [
    //         {
    //             reason: "Przejazd na czerwonym świetle",
    //             fine: 1500,
    //             date: 1677343352,
    //             officer: "[02] Moj stary"
    //         }
    //     ],
    //     jails: [
    //         {
    //             reason: "Posiadanie broni bez licencji",
    //             fine: 15000,
    //             jail: 150,
    //             date: 1677343352,
    //             officer: "[02] Moj stary"
    //         }
    //     ],
    //     notes: [
    //         {
    //             id: 2,
    //             reason: "poszukiwany za handel narkotykami",
    //             date: 1677343352,
    //             officer: "[01] Michael Birch"
    //         },
    //     ],
    //     vehicles: [
    //         {
    //             model: "blista",
    //             plate: "XYZ 1234",
    //             status: "Poszukiwany"
    //         }
    //     ]
    // })


    const searchClosest = () => {
        if (searchCooldown) return;
        setResults([])
        setCooldown(true)
        setTimeout(() => {
            setCooldown(false)
        }, 2000)

        fetchNui("search", {
            value: null,
            type: 'citizen'
        })
    }

    function searchCitizen(){
        if (searchCooldown) return;
        if (!search.current) return;
        const value: string = search.current.value
        if (value.length < 1) return;

        setResults([])
        setCooldown(true)
        setTimeout(() => {
            setCooldown(false)
        }, 2000)
        fetchNui("search", {
            value,
            type: 'citizen'
        })
    }

    useEffect(() => {

        const enterClicked = (event: KeyboardEvent) => {
            if (event.key !== 'Enter') return;
            if (document?.activeElement?.id !== 'searchcit') return;
            searchCitizen()
        }

        window.addEventListener('keyup', enterClicked)

        return () => window.removeEventListener('keyup', enterClicked)
    })

    useNuiEvent('searchResults', ({info, type}) => {
        setCurrentResult(null)
        if(type == 'citizen'){
            setResults(info)
        }
    })

    const setData = async (t: string, identifier: string) => {
        const data = await fetchNui("setData", {type: t, identifier: identifier})
        setCurrentResult(data)
    }

    const refreshData = () => {
        if (!currentResult) return;
        setData(currentResult.type, currentResult.identifier || currentResult.plate)
    }

    React.useEffect(() => {
        const back = () => {
            const tariff = document.getElementById("tariff")
            if (currentResult && currentResult.type && !tariff) {
                setCurrentResult(null)
            }
        }
        window.addEventListener('goBack', back)

        return () => window.removeEventListener('goBack', back)
    })

    

    return (
        <div className="files-container" style={{padding: (currentResult && currentResult.type == "citizen") && "0 36px"}}>
            <div className="files" style={{width: (currentResult && currentResult.type == "citizen") && "1004px"}}>
                {currentResult === null && <>
                
                    <TitleBlock text={Locale['FILES_SEARCHER'] + (Locale['FILES_SEARCH_FOR_CITIZEN'])}/>
                    <div className="searcher">
                        <input placeholder={Locale['FILES_SEARCHER'] + (Locale['FILES_SEARCH_FOR_CITIZEN']) + '...'} id="searchcit" ref={search}/>
                        <div className="closest" onClick={searchCitizen}>
                            {Locale['SEARCH'] || 'Search'}
                        </div>
                        {blockFunctions?.ShowNearest &&
                            <div className="closest" onClick={searchClosest}>
                                {Locale['FILES_NEAREST'] || 'Nearest'}
                            </div>
                        }

                    </div>
                    {results.length > 0 && 
                        <>
                            <TitleBlock text={Locale['FILES_SEARCH_FOR_CITIZEN']}/>
                            <div className="results-container">
                                <div className="results-header">
                                    <span style={{width: "446px"}}>
                                        {Locale['FILES_NAME'] || 'Citizen fullname'}
                                    </span>
                                    <span style={{width: "265px"}}>
                                        {Locale['FILES_BIRTH'] || 'Citizen birthdate'}
                                    </span>
                                </div>

                                <div className="results-results">
                                    <table>
                                        {results.map((value, index) => (
                                            <tr key={index} className="results-row" onClick={() => setData("citizen", value.identifier)}>
                                                <td style={{width: "446px"}}>
                                                    <span>{value.firstname + " " + value.lastname}</span>
                                                </td>
                                                <td style={{width: "265px"}}>
                                                    <span>{value.dateofbirth}</span>
                                                </td>
                                            </tr>
                                        ))}
                                    </table>
                                </div>
                            </div>
                            
                        </>
                    }

                </>}
                {currentResult && <CitizenData data={currentResult} refresh={refreshData}/>}
            </div>
        </div>
    )
}

export default FilesCitizen