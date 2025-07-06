import { IoMdClose } from "react-icons/io";
import { useState } from "react";
import useData from "../../../../../hooks/useData";
import useLocales from "../../../../../hooks/useLocales";
import { formatNumberWithComma } from "../../../../../utils/misc";
import classNames from "classnames";
import { RoomTypes } from "../../../../../types/BasicTypes";
import { fetchNui } from "../../../../../utils/fetchNui";
import { FaStairs } from "react-icons/fa6";
import { BiDoorOpen } from "react-icons/bi";
import { IoIosArrowForward, IoIosArrowBack } from "react-icons/io";

export const RoomList: React.FC = () => {
  const { locale } = useLocales();
  const { availableRooms, PlayerProfile, purchaseApartmentRoom } = useData();
  const [inPurchaseProperty, setInPurchaseProperty] = useState<boolean>(false);
  const [selectedDay, setSelectedDay] = useState<number>(0);
  const [selectedRoom, setSelectedRoom] = useState<RoomTypes>({} as RoomTypes);

  const handleConfirmPurchase = async (
    e: React.MouseEvent<HTMLButtonElement>
  ) => {
    e.preventDefault();
    const response = await purchaseApartmentRoom(selectedDay, selectedRoom);
    if (response) {
      setSelectedDay(0);
      setInPurchaseProperty(false);
      fetchNui("nui:hideFrame", null, true);
    }
  };

  const handlePurchaseProp = (
    e: React.MouseEvent<HTMLButtonElement>,
    room: RoomTypes
  ) => {
    e.preventDefault();
    setSelectedRoom(room);
    setInPurchaseProperty(true);
  };

  const handleSelectDay = (
    e: React.MouseEvent<HTMLButtonElement>,
    i: number
  ) => {
    e.preventDefault();
    if (i + 1 == selectedDay) {
      setSelectedDay(0);
    } else setSelectedDay(i + 1);
  };

  return (
    <div className="p-3 w-full h-full overflow-auto scrollbar-hide">
      <div
        className={classNames(
          "flex flex-wrap justify-center gap-3 overflow-auto scrollbar-hide",
          { "blur-[13px]": inPurchaseProperty }
        )}
      >
        {availableRooms.map((room, key) => (
          <div
            key={key}
            className="w-[232px] shrink-0 bg-linear-1 rounded-lg p-3"
          >
            <div className="rounded-md bg-white/[0.09] h-[132px] border border-solid border-white/[0.07] overflow-hidden mb-2">
              <img
                src="images/room_preview.png"
                className="w-full h-full opacity-80"
                alt="room_preview"
              />
            </div>
            <div>
              <div id="label" className="flex justify-between mb-2">
                <div className="flex gap-2 items-center">
                  <div
                    className="border border-solid border-white rounded-[4px] p-1 min-w-6 max-w-6 min-h-6 max-h-6"
                    style={{
                      background:
                        "radial-gradient(177.24% 177.24% at 50% 50%, rgba(255, 255, 255, 0.50) 0%, rgba(0, 0, 0, 0.00) 100%)",
                    }}
                  >
                    <img
                      className="w-full h-full"
                      src="images/icons/address.svg"
                      alt="address-svg"
                    />
                  </div>
                  <h1 className="text-11 font-bold mr-2">
                    {locale.text_label}
                  </h1>
                </div>
                <div className="flex items-center whitespace-nowrap overflow-hidden">
                  <h1 className="text-white font-sentic_light text-11 text-ellipsis overflow-hidden">
                    {room.label}
                  </h1>
                </div>
              </div>
              <div className="flex justify-between mb-2">
                <div className="flex gap-2 items-center">
                  <div
                    className="border border-solid border-white rounded-[4px] p-1 min-w-6 max-w-6 min-h-6 max-h-6"
                    style={{
                      background:
                        "radial-gradient(177.24% 177.24% at 50% 50%, rgba(255, 255, 255, 0.50) 0%, rgba(0, 0, 0, 0.00) 100%)",
                    }}
                  >
                    <FaStairs className="text-white" />
                  </div>
                  <h1 className="text-11 font-bold mr-2 text-white">
                    {locale.text_floor}
                  </h1>
                </div>
                <div className="flex items-center whitespace-nowrap overflow-hidden">
                  <h1 className="text-white text-13 text-ellipsis overflow-hidden font-bold">
                    {room.floor}
                  </h1>
                </div>
              </div>
              <div className="flex justify-between mb-2">
                <div className="flex gap-2 items-center">
                  <div
                    className="border border-solid border-white rounded-[4px] p-1 min-w-6 max-w-6 min-h-6 max-h-6"
                    style={{
                      background:
                        "radial-gradient(177.24% 177.24% at 50% 50%, rgba(255, 255, 255, 0.50) 0%, rgba(0, 0, 0, 0.00) 100%)",
                    }}
                  >
                    <BiDoorOpen className="text-white" />
                  </div>
                  <h1 className="text-11 font-bold mr-2 text-white">
                    {locale.text_door_number}
                  </h1>
                </div>
                <div className="flex items-center whitespace-nowrap overflow-hidden">
                  <h1 className="text-white text-13 text-ellipsis overflow-hidden font-bold">
                    {room.room_id}
                  </h1>
                </div>
              </div>
              <div id="price" className="flex justify-between mb-2">
                <div className="flex gap-2 items-center">
                  <div
                    className="border border-solid border-8BEBBD rounded-[4px] p-1 min-w-6 max-w-6 min-h-6 max-h-6"
                    style={{
                      background:
                        "radial-gradient(177.24% 177.24% at 50% 50%, rgba(139, 235, 189, 0.50) 0%, rgba(0, 0, 0, 0.00) 100%)",
                    }}
                  >
                    <img
                      className="h-4 w-full"
                      src="images/icons/dolar.svg"
                      alt="dolar-svg"
                    />
                  </div>
                  <h1 className="text-11 text-8BEBBD font-bold mr-2">
                    {locale.text_market_price}
                  </h1>
                </div>
                <div className="flex items-center whitespace-nowrap overflow-hidden">
                  <h1 className="text-ellipsis overflow-hidden text-13 text-8BEBBD font-bold">
                    <span className="mr-0.5">{locale.text_money_type}</span>
                    <span>{formatNumberWithComma(room.price)}</span>
                  </h1>
                </div>
              </div>
            </div>
            <button
              onClick={(e) => handlePurchaseProp(e, room)}
              className="border border-solid border-69E7AA w-full h-8 brightness-90 hover:brightness-100"
              style={{
                background:
                  "radial-gradient(177.24% 177.24% at 50% 50%, rgba(105, 231, 170, 0.25) 0%, rgba(0, 0, 0, 0.00) 100%)",
              }}
            >
              <h1 className="text-13 text-69E7AA font-semibold">
                {locale.text_purchase_property}
              </h1>
            </button>
          </div>
        ))}
      </div>
      {inPurchaseProperty && selectedRoom.room_id && (
        <div className="absolute w-full h-full top-0 left-0 bg-black/50 rounded flex items-center justify-center">
          <div className="p-2 bg-white/10 rounded-lg w-[440px] mx-auto border border-solid border-white/[0.07]">
            <div className="mb-3 flex items-center">
              <div>
                <h1 className="font-bold text-13 text-8BEBBD">
                  {locale.text_purchase_property}
                </h1>
                <h1 className="font-semibold text-11 text-white/50">
                  • {locale.desc_purchase_propery}
                </h1>
              </div>
              <button
                className="ml-auto"
                onClick={() => setInPurchaseProperty(false)}
              >
                <IoMdClose className="w-4 h-4 text-white/40 hover:text-white" />
              </button>
            </div>
            <div className="grid grid-cols-5 gap-2 mb-3">
              <div className="col-span-2">
                <div className="p-2 rounded-t-lg bg-white/15 border border-white/35 flex justify-between items-center">
                  <h1 className="font-bold text-11 text-white">
                    {locale.text_floors}
                  </h1>
                  <h1 className="font-bold text-11 text-white">
                    {selectedRoom.floor}
                  </h1>
                </div>
                <div className="p-2 rounded-b-lg bg-white/10 border border-t-0 border-white/15 flex justify-between items-center h-11">
                  <div className="w-14 h-full rounded-l border border-white/[0.07] bg-white/[0.09] flex items-center justify-center">
                    <IoIosArrowBack />
                  </div>
                  <div className="w-full h-full border-y border-white/[0.07] bg-white/[0.09] flex items-center justify-center">
                    <h1 className="text-white font-bold text-13">
                      {selectedRoom.floor}
                    </h1>
                  </div>
                  <div className="w-14 h-full rounded-r border border-white/[0.07] bg-white/[0.09] flex items-center justify-center">
                    <IoIosArrowForward />
                  </div>
                </div>
              </div>
              <div className="col-span-3">
                <div className="p-2 rounded-t-lg bg-white/15 border border-white/35 flex justify-between items-center">
                  <h1 className="font-bold text-11 text-white">
                    {locale.text_name}
                  </h1>
                </div>
                <div className="p-2 rounded-b-lg bg-white/10 border border-t-0 border-white/15 flex justify-between items-center h-11">
                  <h1 className="w-full text-white text-13 font-bold ring-0 outline-none p-1 rounded border border-white/[0.07] bg-white/[0.09]">
                    {PlayerProfile.characterName}
                  </h1>
                </div>
              </div>
            </div>
            <div className="grid grid-cols-5 gap-2">
              <div className="col-span-2">
                <div className="p-2 rounded-t-lg bg-white/15 border border-white/35 flex justify-between items-center">
                  <h1 className="font-bold text-11 text-white">
                    {locale.text_room}
                  </h1>
                  <h1 className="font-bold text-11 text-white">
                    {selectedRoom.room_id}
                  </h1>
                </div>
                <div className="p-2 rounded-b-lg bg-white/10 border border-t-0 border-white/15 flex justify-between items-center h-11">
                  <div className="w-14 h-full rounded-l border border-white/[0.07] bg-white/[0.09] flex items-center justify-center">
                    <IoIosArrowBack />
                  </div>
                  <div className="w-full h-full border-y border-white/[0.07] bg-white/[0.09] flex items-center justify-center">
                    <h1 className="text-white font-bold text-13">
                      {selectedRoom.room_id}
                    </h1>
                  </div>
                  <div className="w-14 h-full rounded-r border border-white/[0.07] bg-white/[0.09] flex items-center justify-center">
                    <IoIosArrowForward />
                  </div>
                </div>
              </div>
              <div className="col-span-3 grid grid-cols-2 gap-1">
                <div>
                  <div className="p-2 rounded-tl-lg bg-white/15 border border-white/35 flex justify-between items-center">
                    <h1 className="font-bold text-11 text-white">
                      {locale.text_signature}
                    </h1>
                  </div>
                  <div className="p-2 rounded-bl-lg bg-white/10 border border-t-0 border-white/15 flex justify-between items-center h-11">
                    <span className="w-full text-white text-13 font-bold ring-0 outline-none p-1 rounded border border-white/[0.07] bg-white/[0.09] text-ellipsis">
                      {PlayerProfile.characterName}
                    </span>
                  </div>
                </div>
                <div className="p-2 rounded-r-lg bg-white/15 border border-white/5 flex flex-col items-center justify-center gap-1 overflow-hidden text-ellipsis whitespace-nowrap">
                  <h1 className="text-13 -rotate-6 text-8BEBBD font-corvetta overflow-hidden text-ellipsis brightness-125">
                    {PlayerProfile.characterName}
                  </h1>
                </div>
              </div>
            </div>
            <div className="w-full border rounded-lg border-solid border-white/20 bg-white/[0.09] p-2 mt-3">
              <div className="flex justify-between items-center gap-2 px-2">
                <div className="flex gap-1.5 font-bold text-11 text-white pb-2 border-b-2 border-white/35 mt-auto whitespace-nowrap px-1">
                  <h1>{locale.text_rent_daily}</h1>
                </div>
                <div className="pb-2 border-b-2 border-white/35 w-full mt-auto"></div>
                <div className="flex items-center justify-center mt-auto gap-2">
                  <div className="pb-2 border-b-2 border-white/35 mt-auto flex items-center justify-center px-3">
                    <IoIosArrowBack />
                  </div>
                  <div className="pb-2 border-b-2 border-white/35 mt-auto flex items-center justify-center px-3">
                    <IoIosArrowForward />
                  </div>
                </div>
              </div>
              <div className="px-2 mt-2 grid grid-cols-10 gap-2">
                {[...Array(30)].map((_, i) => {
                  return (
                    <button
                      key={i}
                      onClick={(e) => handleSelectDay(e, i)}
                      className={classNames(
                        "w-8 h-6 flex items-center justify-center rounded-sm hover:text-black/50 hover:bg-8BEBBD",
                        {
                          "text-black/50 bg-8BEBBD": selectedDay == i + 1,
                          "bg-white/15 text-white": selectedDay != i + 1,
                        }
                      )}
                    >
                      <h1 className="font-medium">{i + 1}</h1>
                    </button>
                  );
                })}
              </div>
            </div>
            <div className="mt-2 p-2 rounded border border-solid bg-white/15 border-white/35">
              <h1 className="text-white text-11 overflow-hidden text-ellipsis whitespace-nowrap font-sentic_light">
                <span className="mr-1">{locale.text_label}:</span>
                <span>{selectedRoom.label}</span>
              </h1>
            </div>
            {selectedDay == 0 && (
              <div className="mt-2 p-2 rounded border border-solid bg-8AD5FF/15 border-8AD5FF/35">
                <h1 className="text-8AD5FF font-sentic_light text-11">
                  ! {locale.no_rent}
                </h1>
              </div>
            )}
            <div className="flex items-center justify-between border-t my-3 py-3 border-white/15">
              <h1 className="font-bold text-13 text-white">
                {locale.text_price}
              </h1>
              <h1 className="font-bold text-13">
                <span className="text-8BEBBD">$ </span>
                {selectedDay == 0
                  ? formatNumberWithComma(selectedRoom.price)
                  : formatNumberWithComma(
                      selectedRoom.daily_price * selectedDay
                    )}
              </h1>
            </div>
            <button
              onClick={handleConfirmPurchase}
              className="border border-solid border-8BEBBD w-full rounded-md h-10 hover:brightness-110"
              style={{
                background:
                  "radial-gradient(177.24% 177.24% at 50% 50%, rgba(139, 235, 189, 0.27) 0%, rgba(0, 0, 0, 0.00) 100%)",
              }}
            >
              <h1 className="font-sentic_bold font-bold text-13 text-8BEBBD">
                {locale.text_confirm_purchase}
              </h1>
            </button>
          </div>
        </div>
      )}
    </div>
  );
};
