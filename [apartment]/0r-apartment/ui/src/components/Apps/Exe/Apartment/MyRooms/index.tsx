import { useState } from "react";
import useData from "../../../../../hooks/useData";
import { getDateTimeDifference } from "../../../../../utils/misc";
import { MdExitToApp } from "react-icons/md";
import { fetchNui } from "../../../../../utils/fetchNui";
import { InRoomTypes } from "../../../../../types/BasicTypes";

export const MyRooms = () => {
  const [isLoading, setIsLoading] = useState<boolean>(false);
  const { PlayerProfile, defaultRooms } = useData();

  const handleExitRoom = async (
    e: React.MouseEvent<HTMLButtonElement>,
    room: InRoomTypes
  ) => {
    e.preventDefault();
    if (isLoading) return;
    setIsLoading(true);
    const response = await fetchNui(
      "nui:exitRoomRemote",
      {
        apartmentId: room.apartment_id,
        roomId: room.room_id,
      },
      true
    );
    if (response) setIsLoading(false);
  };

  return (
    <div className="p-3 flex flex-col gap-3">
      {PlayerProfile.rooms.map((room, i) => {
        const defRoom = defaultRooms.find(
          (_room) => _room.room_id == room.room_id
        );
        const timediff = getDateTimeDifference(room.due_date);
        const strTimediff = timediff.days + "d" + " " + timediff.hours + "h";
        return (
          <div
            key={i}
            className="p-2 rounded bg-white/10 border border-white/10 flex items-center gap-2"
          >
            <div
              className="w-8 h-8 bg-bottom bg-cover rounded"
              style={{
                backgroundImage: 'url("images/room_preview.png")',
              }}
            ></div>
            <h1 className="text-13">{defRoom?.label},</h1>
            <h1 className="text-13">Apartment: {room.apartment_id},</h1>
            <h1 className="text-13">Floor: {defRoom?.floor},</h1>
            <h1 className="text-13">Room: {room.room_id},</h1>
            <h1 className="text-13">
              Rental: {room.life_time ? "Life Time" : strTimediff}
            </h1>
            <button
              onClick={(e) => handleExitRoom(e, room)}
              className="p-1.5 rounded border border-solid border-f3505a hover:brightness-110 text-f3505a ml-auto"
              style={{
                background:
                  "radial-gradient(177.24% 177.24% at 50% 50%, rgba(243,80,90, .25) 0%, rgba(0, 0, 0, 0.00) 100%)",
              }}
            >
              <MdExitToApp />
            </button>
          </div>
        );
      })}
    </div>
  );
};
