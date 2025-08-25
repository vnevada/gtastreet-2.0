import React, { useState } from 'react'
import { getImagePath } from '../../../../providers/images'
import './profile.scss'
import ConfirmModal from '../../../Modals/ConfirmModal'
import { useLocaleState } from '../../../../state/locale'
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome'
import { faX } from '@fortawesome/free-solid-svg-icons'
import { fetchNui } from '../../../../utils/fetchNui'
import { usePoliceCarListData } from '../../../../state/policeCars'

const Profile: React.FC<{ data: any, refresh: () => void }> = ({ data, refresh }) => {
    const [deleteCar, setDeleteCar] = useState<boolean>(false)
    const [addCar, setAddCar] = useState<boolean>(false)
    const [clickedCar, setClickedCar] = useState<number>(0)

    const Locale = useLocaleState()
    const carList = usePoliceCarListData()

    const onClickDelete = () => {
        fetchNui('qf_mdt/newcars/remove', { value: clickedCar })
        setDeleteCar(false)
        refresh()
    }

    const onClickAdd = () => {
        const d_data = document.querySelector('.car_model_bla_bla') as HTMLSelectElement

        fetchNui('qf_mdt/newcars/add', { value: data, car: d_data.value })
        setAddCar(false)
        refresh()
    }


    return (
        <>
            {deleteCar && <ConfirmModal label={'Zabierz auto'} text={"Jesteś pewny że chcesz zabrać to auto od officera?"} submitLabel={'Tak'} cancelLabel={'Nie'} onSubmit={onClickDelete} onCancel={() => setDeleteCar(false)} />}
            {addCar && <>
                <div className="background" onClick={() => setAddCar(false)}></div>
                <div className="modal-container">
                    <div className="modal-header">
                        <div className="modal-label">
                            Wybierz auto ktore chcesz dodać.
                        </div>
                        <div className="modal-close" onClick={() => setAddCar(false)}>
                            <FontAwesomeIcon icon={faX} />
                        </div>
                    </div>
                    <div className="modal-content">
                        <div className="dispatch-modal">
                            <select className='car_model_bla_bla'>
                                <option>{Locale['DISPATCH_CHOOSE_CAR']}</option>
                                {carList.map((value, index) => (
                                    <option key={index} value={value.resp}>
                                        {value.name}
                                    </option>
                                ))}
                            </select>
                        </div>
                    </div>
                    <div className="modal-footer" onClick={onClickAdd}>
                        <div className="btn">
                            Nowy
                        </div>
                    </div>
                </div>
            </>}



            <div className="profile_container">
                <div className="profile">
                    <div className="top">
                        <div className="avatar">
                            <img src={data.avatar ? data.avatar : getImagePath('user')} />
                        </div>
                        <div className="names">
                            <div className="tag">
                                <div className='texter'>
                                    <span>PEŁNE IMIE</span>
                                    <div className="line"></div>
                                </div>
                                <div className="name">{data.firstname} {data.lastname}</div>
                            </div>
                            <div className="tag">
                                <div className='texter'>
                                    <span>CZY NALEŻY DO DEPARTAMENTU</span>
                                    <div className="line"></div>
                                </div>
                                <div className="name">{data.isPolice ? 'TAK' : 'NIE'}</div>
                            </div>
                            <div className="tag">
                                <div className='texter'>
                                    <span>GODZINY</span>
                                    <div className="line"></div>
                                </div>
                                <div className="name">{data.isPolice ? (data.hours).toLocaleString() : 'BRAK INFORMACJI W BAZIE DANYCH POLICJI!'}</div>
                            </div>
                            <div className="tag">
                                <div className='texter'>
                                    <span>ILOŚĆ POSIADANYCH POJAZDÓW</span>
                                    <div className="line"></div>
                                </div>
                                <div className="name">{data.cars.length}</div>
                            </div>
                        </div>

                    </div>


                    <div className="btns">
                        <div className="btn" onClick={() => setAddCar(true)}>DODAJ POJAZD</div>
                    </div>
                    <div className="profile_data">
                        {data.cars.map((value: any, index: number) => (
                            <div className="data" key={index} onClick={() => { setDeleteCar(true); setClickedCar(value.id) }}>
                                <div className="left">
                                    <div className="picture">
                                        <img src={value.picture ? getImagePath(value.picture) : getImagePath('car')} />
                                    </div>
                                </div>

                                <div className="right">
                                    <div className="name">{value.name}</div>
                                    <div className="spawn_name">{value.plate}</div>
                                </div>
                            </div>
                        ))}
                    </div>


                </div>
            </div>
        </>
    )
}

export default Profile