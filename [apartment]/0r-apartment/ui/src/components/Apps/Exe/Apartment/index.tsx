import { useEffect, useState } from "react";
import useData from "../../../../hooks/useData";
import { RoomDetail } from "./RoomDetail";
import { RoomList } from "./RoomList";
import { FaHome } from "react-icons/fa";
import { FaPersonShelter } from "react-icons/fa6";
import { MyRooms } from "./MyRooms";

const Apartment: React.FC = () => {
  const { inRoom, PlayerProfile } = useData();

  const [page, setPage] = useState<"list" | "owned">("list");

  useEffect(() => {
    if (PlayerProfile?.rooms?.length == 0) {
      setPage("list");
    }
  }, [PlayerProfile.rooms]);

  return (
    <div className="w-full h-full relative">
      {!inRoom.guest && (
        <>
          <div className="w-full flex items-center justify-end gap-3 p-2">
            <button
              onClick={() => setPage("list")}
              className="p-1.5 rounded border border-solid border-FF967F hover:brightness-110 text-FF967F"
              style={{
                background:
                  "radial-gradient(177.24% 177.24% at 50% 50%, rgba(255,150,127, 0.4) 0%, rgba(0, 0, 0, 0.00) 100%)",
              }}
            >
              <FaHome />
            </button>
            <button
              hidden={PlayerProfile.rooms.length == 0}
              onClick={() => setPage("owned")}
              className="p-1.5 rounded border border-solid border-8BEBBD hover:brightness-110 text-8BEBBD"
              style={{
                background:
                  "radial-gradient(177.24% 177.24% at 50% 50%, rgba(139, 235, 189, 0.4) 0%, rgba(0, 0, 0, 0.00) 100%)",
              }}
            >
              <FaPersonShelter />
            </button>
          </div>
          <hr className="bg-4B/50 border-0 h-px" />
        </>
      )}
      {inRoom.guest ? (
        <RoomDetail />
      ) : page == "list" ? (
        <RoomList />
      ) : (
        <MyRooms />
      )}
    </div>
  );
};
export default Apartment;
