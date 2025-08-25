import { FontAwesomeIcon } from '@fortawesome/react-fontawesome'
import TitleBlock from '../../TitleBlock'
import './profiles.scss'
import { faUser } from '@fortawesome/free-solid-svg-icons'
import React, { useState } from 'react'
import Profile from './profile/profile'
import { fetchNui } from '../../../utils/fetchNui'
import { usePoliceCarsData } from '../../../state/policeCars'

const Profiles: React.FC = () => {
    const policeCars = usePoliceCarsData()
    const [currentResult, setCurrentResult] = useState<any>(null)
    const [currentResultIdentifier, setCurrentResultIdentifier] = useState<string>('')

    const setData = async () => {
        const data = await fetchNui("setPoliceCarAgain", { value: currentResultIdentifier })
        setCurrentResult(data)
    }

    const refreshData = () => {
        setData()
    }

    React.useEffect(() => {
        const back = () => {
            if (currentResult) {
                setCurrentResult(null)
            }
        }
        window.addEventListener('goBack', back)

        return () => window.removeEventListener('goBack', back)
    })

    return (
        <>
            {currentResult ?

                <Profile data={currentResult} refresh={refreshData} />

                :

                <div className="profiles_container">
                    <div className="profiles">
                        <TitleBlock text={'OFFICER PROFILES'} />
                        <div className="searcher">
                            <input placeholder={'Search for officer'} className='search_officer' />
                        </div>

                        <div className="users">
                            {policeCars.map((value, index) => {
                                const search = document.querySelector('.search_officer') as HTMLInputElement
                                const search_value = search ? search.value.toLowerCase() : ''
                                const name_search = (value.firstname+' '+value.lastname).toLowerCase()

                                return (
                                    <>
                                        {name_search.includes(search_value) &&
                                            <div className="user" key={index} onClick={() => { setCurrentResult(value); setCurrentResultIdentifier(value.identifier) }} style={{border: value.online ? '1px solid green' : '1px solid red'}}>
                                                <div className="icon"><FontAwesomeIcon icon={faUser} /></div>
                                                <div className="name">{value.firstname} {value.lastname}</div>
                                            </div>
                                        }
                                    </>
                                )
                            })}
                        </div>

                    </div>
                </div>

            }

        </>
    )
}

export default Profiles