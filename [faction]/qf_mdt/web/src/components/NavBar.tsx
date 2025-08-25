import React, { Dispatch, SetStateAction, useState } from "react";
import './Navbar.scss'
import './color_settings.scss'
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome'
import { faHome, faFolderOpen, faBullhorn, faHandcuffs, faCircleInfo, faHotel, faHandPaper, faWalkieTalkie, faCar, faPerson, faCamera, faMoneyBillWave, faBlackboard, faBell, faUserGroup } from '@fortawesome/free-solid-svg-icons'
import { fetchNui } from "../utils/fetchNui";
import { useLocaleState } from "../state/locale";
import { filesShower } from "./App";
import { usePlayerDataState } from "../state/playerData";
import { useBlockSettingsState } from "../state/blocksettings";
import { useNavbarData } from "../state/navbar";
import { debugData } from "../utils/debugData";


interface Navigation {
    icon: any;
    title: string;
    subtitle: string;
    href: string;
}

debugData([
    {
        action: 'setNavbar',
        data: {
            home:true,
            annoucements:true,
            files:true,
            sep_files:false,
            police_list:true,
            house_list:true,
            radio_codes:true,
            warrants:true,
            evidences:true,
            notifications:true,
            dispatch:true,
            customcars: true,
        },
    }
])


const NavBar: React.FC<{href: string, setHref: Dispatch<SetStateAction<string>>}> = ({href, setHref}) => {
    const Locale = useLocaleState()
    const [showSettings, setShowSettings] = useState<boolean>(true)
    const playerData = usePlayerDataState()
    const blockSettings = useBlockSettingsState()
    const navbar = useNavbarData()

    const navigations: Navigation[] = [];
    function createNavigation(
        icon: any,
        titleKey: string,
        defaultTitle: string,
        subtitleKey: string,
        defaultSubtitle: string,
        href: string
    ): Navigation {
        return {
            icon,
            title: Locale[titleKey] || defaultTitle,
            subtitle: Locale[subtitleKey] || defaultSubtitle,
            href
        };
    }
    

    if((blockSettings?.blockSettings == true) && (typeof(playerData?.job.grade) == 'number') && (blockSettings?.blockSettingsGrade > playerData?.job.grade)){
        if(showSettings == true){
            setShowSettings(false)
        }
    } else {
        if(showSettings == false){
            setShowSettings(true)
        }
    }
    
    if(navbar){
        if(navbar.home){navigations.push(createNavigation(faHome, 'MAIN_PAGE_TITLE', 'Home', 'MAIN_PAGE_DESC', '', 'home'));}
        if(navbar.annoucements){navigations.push(createNavigation(faBullhorn, 'ANNOUCEMENTS_PAGE_TITLE', 'Annoucements', 'ANNOUCEMENTS_PAGE_DESC', '', 'annoucements'));}
        if(navbar.files){navigations.push(createNavigation(faFolderOpen, 'FILES_PAGE_TITLE', 'Files', 'FILES_PAGE_DESC', '', 'files'));}
        if(navbar.sep_files){
            navigations.push(createNavigation(faPerson, 'CITIZEN_FILE', 'Citizen file', 'FILES_PAGE_DESC', '', 'FilesCitizen'));
            navigations.push(createNavigation(faCar, 'VEHICLES_FILE', 'Vehicles file', 'FILES_PAGE_DESC', '', 'FilesVehicle'));
        }
        if(navbar.police_list){navigations.push(createNavigation(faHandcuffs, 'POLICE_PAGE_TITLE', 'Police List', 'POLICE_PAGE_DESC', '', 'policelist'));}
        if(navbar.house_list){navigations.push(createNavigation(faHotel, 'POLICE_PAGE_HOUSES', 'House List', '', '', 'houses'));}
        if(navbar.radio_codes){navigations.push(createNavigation(faWalkieTalkie, 'POLICE_PAGE_CODES', 'Radio Codes', '', '', 'codes'));}
        if(navbar.warrants){navigations.push(createNavigation(faHandPaper, 'POLICE_PAGE_WARRANTS', 'Warrants', '', '', 'warrants'));}
        if(navbar.evidences){navigations.push(createNavigation(faCamera, 'EVIDENCES', 'Evidences', '', '', 'evidences'));}
        if(navbar.customcars && ((blockSettings && playerData) && blockSettings.BlockProfiles <= playerData.job.grade)){navigations.push(createNavigation(faUserGroup, 'PROFILES', 'Profiles', '', '', 'profiles'));}
        if(navbar.dispatch){
            if (blockSettings?.notifDispatch && blockSettings?.qfDispatch) {
                navigations.push(createNavigation(faBell, 'DISPATCH_PAGE_TITLE1', 'Notifications', '', '', 'notifdispatch'));
                navigations.push(createNavigation(faCircleInfo, 'DISPATCH_PAGE_TITLE2', 'Dispatch', '', '', 'dispatch'));
            } else if (blockSettings?.notifDispatch) {
                navigations.push(createNavigation(faCircleInfo, 'DISPATCH_PAGE_TITLE', 'Dispatch', '', '', 'notifdispatch'));
            } else if (blockSettings?.qfDispatch || blockSettings?.cdDispatch) {
                navigations.push(createNavigation(faCircleInfo, 'DISPATCH_PAGE_TITLE', 'Dispatch', '', '', 'dispatch'));
            }
        }
    }

    const closeUI = () => {
        fetchNui("closeUI")
    }

    var aaa = document.getElementById('second_href') as HTMLSpanElement

    const NavigationButton: React.FC<{data: Navigation}> = ({data}) => {
        return (
            <div className={"navbar-button " + (data.href == href ? 'selected' : '')} onClick={() => {setHref(data.href); aaa.textContent = ''}}>
                <div className="navbar-icon">
                    <FontAwesomeIcon icon={data.icon}/>
                </div>
                <div className="navbar-desc">
                    <p className="navbar-title">{data.title}</p>
                </div>
            </div>
        )
    }

    return (
        <div className="navbar">
            <div className="logo">
                <div className="logo-title">
                    <p style={{color: '#316BFF'}}>{Locale['JOB_TITLE'] || 'POLICE'}</p>
                    <p>{Locale['MDT_TITLE'] || 'MDT LSPD'}</p>
                </div>
                <div className="logo-rectangle">

                </div>
                <div className="logo-subtitle">
                    {Locale['MDT_DESC'] || ''}
                </div>
            </div>

            <div className="navigation">
                {navigations.map((value, index) => (
                    <NavigationButton key={index} data={value}/>
                ))}
            </div>
            <div className="nav-footer">
                    {(showSettings == true) ?
                        <>
                            <button onClick={() =>  setHref("settings")}>
                                {Locale['SETTINGS'] || 'Settings'}
                            </button>
                        </>

                        :

                        <>
                            <button style={{opacity: 0.0}}>
                                {Locale['SETTINGS'] || 'Settings'}
                            </button>
                        </>

                    }

                <button onClick={() => setHref("notes")}>
                    {Locale['NOTEPAD'] || 'Notepad'}
                </button>
                <button className="long" onClick={() => closeUI()}>
                    {Locale['LOGOUT'] || 'Logout'}
                </button>
            </div>
        </div>
    )
}

export default NavBar