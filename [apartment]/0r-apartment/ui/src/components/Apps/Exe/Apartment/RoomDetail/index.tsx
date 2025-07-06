import classNames from "classnames";
import useData from "../../../../../hooks/useData";
import useLocales from "../../../../../hooks/useLocales";
import { getDateTimeDifference } from "../../../../../utils/misc";
import { fetchNui } from "../../../../../utils/fetchNui";
import { GrUserAdmin } from "react-icons/gr";
import { BiSolidCctv } from "react-icons/bi";
import { useRef, useState } from "react";
import { IoInfiniteSharp } from "react-icons/io5";

export const RoomDetail: React.FC = () => {
  const [isLoading, setIsLoading] = useState<boolean>(false);
  const { locale } = useLocales();
  const { inRoom, wallColors } = useData();
  const permRef = useRef<HTMLInputElement>(null);

  const timediff = getDateTimeDifference(inRoom.due_date);
  const strTimediff = timediff.days + "d" + " " + timediff.hours + "h";

  const handleChangeWallColor = async (
    e: React.MouseEvent<HTMLButtonElement>
  ) => {
    e.preventDefault();
    if (isLoading) return;
    setIsLoading(true);
    if (inRoom.authorized) {
      const color = e.currentTarget.getAttribute("data-id");
      const result = await fetchNui("nui:changeRoomWallColor", color);
      if (result) setIsLoading(false);
    }
  };

  const handleExitRoom = async (e: React.MouseEvent<HTMLButtonElement>) => {
    e.preventDefault();
    if (isLoading) return;
    setIsLoading(true);
    if (inRoom.owner) {
      const response = await fetchNui("nui:exitRoom");
      if (response) setIsLoading(false);
    }
  };

  const handleGivePermUser = async (e: React.MouseEvent<HTMLButtonElement>) => {
    e.preventDefault();
    if (isLoading) return;
    setIsLoading(true);
    if (inRoom.owner) {
      const targetId = permRef.current?.value;
      if (targetId) {
        const response = await fetchNui("nui:givePermUser", targetId, true);
        if (response) setIsLoading(false);
      }
    }
  };

  const handleDeletePermUser = async (
    e: React.MouseEvent<HTMLButtonElement>
  ) => {
    e.preventDefault();
    if (isLoading) return;
    setIsLoading(true);
    if (inRoom.owner) {
      const targetId = e.currentTarget.getAttribute("data-user");
      if (targetId) {
        const response = await fetchNui("nui:deletePermUser", targetId, true);
        if (response) setIsLoading(false);
      }
    }
  };

  const handleAuthorizeUser = async (
    e: React.MouseEvent<HTMLButtonElement>
  ) => {
    e.preventDefault();
    if (isLoading) return;
    setIsLoading(true);
    if (inRoom.owner) {
      const targetId = e.currentTarget.getAttribute("data-user");
      if (targetId) {
        const response = await fetchNui("nui:authorizeUser", targetId, true);
        if (response) setIsLoading(false);
      }
    }
  };

  const handleUpdateLights = async (e: React.MouseEvent<HTMLButtonElement>) => {
    e.preventDefault();
    if (isLoading) return;
    setIsLoading(true);
    if (inRoom.owner) {
      const response = await fetchNui(
        "nui:updateRoomLights",
        !inRoom.options.lights,
        true
      );
      if (response) {
        setTimeout(() => {
          setIsLoading(false);
        }, 2000);
      }
    }
  };

  const handleClickFurniture = (e: React.MouseEvent<HTMLButtonElement>) => {
    e.preventDefault();
    fetchNui("nui:openDecorationMode", null, true);
  };

  const handlOpenCameras = (e: React.MouseEvent<HTMLButtonElement>) => {
    e.preventDefault();
    fetchNui("nui:openCameras", null, true);
  };

  return (
    <div className="p-4">
      <div className="grid grid-cols-12 gap-3 mb-3">
        <div
          className="col-span-4 rounded-[19px] p-4 backdrop-blur"
          style={{
            background:
              "linear-gradient(238deg, rgba(244, 129, 240, 0.07) 0%, rgba(255, 255, 255, 0.07) 100%)",
          }}
        >
          <div className="p-2 rounded-[12px] border border-solid border-white/[0.07] bg-white/10">
            <div className="flex gap-2 items-center">
              <div className="relative flex items-center justify-center">
                <img
                  src="images/icons/polygon_purple.png"
                  alt="polygon_purple"
                />
                <img
                  className="absolute"
                  src="images/icons/chair.png"
                  alt="chair"
                />
              </div>
              <div>
                <h1 className="text-11 font-bold text-white">
                  {locale.text_apartment_about}
                </h1>
                <h1 className="text-white/30 text-11 font-medium">
                  <span className="mr-1">{locale.text_owner} :</span>
                  <span className="font-bold text-E091CF">
                    {inRoom.owner_name}
                  </span>
                </h1>
              </div>
            </div>
          </div>
          <div className="p-2">
            <h1 className="text-white/45 text-9 font-medium">
              Borem ipsum dolor sit amet, consectetur adipiscing elit. Nunc
              vulputa te libero et velit interdum.
            </h1>
          </div>
        </div>
        <div
          className="col-span-8 rounded-[19px] p-4 backdrop-blur flex flex-col"
          style={{
            background:
              "linear-gradient(238deg, rgba(255, 255, 255, 0.07) 0%, rgba(214, 129, 244, 0.07) 100%)",
          }}
        >
          <div className="p-2 rounded-[12px] border border-solid border-white/[0.07] bg-white/10">
            <div className="flex gap-2 items-center">
              <div className="relative flex items-center justify-center">
                <img src="images/icons/time.svg" alt="time" />
              </div>
              <div>
                <h1 className="text-11 font-bold text-white">
                  {locale.text_rental_date}
                </h1>
                <h1 className="text-white/30 text-11 font-medium">
                  <span className="mr-1">{locale.text_time} :</span>
                  <span className="font-bold text-FF967F">
                    {inRoom.life_time ? locale.text_life_time : strTimediff}
                  </span>
                </h1>
              </div>
              <div className="ml-auto relative flex items-center justify-center">
                <img src="images/icons/grid_date.svg" alt="grid_date" />
                <h1 className="absolute mt-2 text-[#282E33] text-lg font-bold">
                  {inRoom.life_time ? <IoInfiniteSharp /> : timediff.days}
                </h1>
              </div>
            </div>
          </div>
          <div className="w-full px-3 flex items-center gap-2 m-auto pt-2">
            <div
              className={classNames(
                "min-w-2.5 min-h-2.5 bg-d9d9d9d9/70 rounded-md",
                {
                  "!bg-f3505a": timediff.days == 0 && !inRoom.life_time,
                }
              )}
            ></div>
            <div
              className={classNames("w-full h-2.5 bg-d9d9d9d9/70 rounded-md", {
                "!bg-FD8080": timediff.days == 0 && !inRoom.life_time,
              })}
            ></div>
            <div
              className={classNames(
                "min-w-2.5 min-h-2.5 bg-d9d9d9d9/70 rounded-md",
                {
                  "!bg-f3505a": timediff.days == 0 && !inRoom.life_time,
                }
              )}
            ></div>
            <div
              className={classNames("w-full h-2.5 bg-d9d9d9d9/70 rounded-md", {
                "!bg-FD8080": timediff.days == 0 && !inRoom.life_time,
              })}
            ></div>
            <div
              className={classNames(
                "min-w-2.5 min-h-2.5 bg-d9d9d9d9/70 rounded-md",
                {
                  "!bg-f3505a": timediff.days == 0 && !inRoom.life_time,
                }
              )}
            ></div>
          </div>
        </div>
      </div>
      <div className="grid grid-cols-12 gap-3">
        <div className="col-span-4">
          <div className="grid grid-flow-row gap-3 mb-3">
            <div
              className="rounded-[19px] p-4 backdrop-blur"
              style={{
                background:
                  "linear-gradient(238deg, rgba(244, 129, 240, 0.07) 0%, rgba(255, 255, 255, 0.07) 100%)",
              }}
            >
              <div className="p-2 rounded-[12px] border border-solid border-white/[0.07] bg-white/10">
                <div className="flex gap-2 items-center">
                  <div className="relative flex items-center justify-center">
                    <img
                      src="images/icons/ellipse_yellow.svg"
                      alt="ellipse_yellow"
                    />
                    <img
                      className="absolute"
                      src="images/icons/brush.svg"
                      alt="brush"
                    />
                  </div>
                  <div>
                    <h1 className="text-11 font-bold text-white">
                      {locale.text_wall_color}
                    </h1>
                    <h1 className="text-white/30 text-11 font-medium">
                      <span className="mr-1">{locale.desc_wall_color}</span>
                    </h1>
                  </div>
                  <div className="ml-auto mr-1">
                    <img
                      className="w-2"
                      src="images/icons/arr_left.svg"
                      alt="arr_left"
                    />
                  </div>
                </div>
              </div>
              <div className="mt-2 p-2 rounded-[12px] border border-solid border-white/[0.07] bg-white/10">
                <div className="flex gap-2 items-center justify-between flex-wrap">
                  {wallColors.map((value, i) => (
                    <button
                      key={i}
                      data-id={value.id}
                      onClick={handleChangeWallColor}
                      className="w-6 h-6 rounded border border-solid border-white/[0.08] hover:scale-105"
                      style={{
                        backgroundColor: value.color,
                      }}
                    ></button>
                  ))}
                </div>
              </div>
            </div>
          </div>
          <div className="grid grid-flow-row gap-3">
            <div
              className="rounded-[19px] p-4 backdrop-blur flex flex-col gap-2"
              style={{
                background:
                  "linear-gradient(238deg, rgba(244, 129, 240, 0.07) 0%, rgba(255, 255, 255, 0.07) 100%)",
              }}
            >
              {inRoom.authorized && (
                <button
                  onClick={handleClickFurniture}
                  className="w-full p-2 rounded-[12px] border border-solid border-white/[0.07] bg-white/10 hover:border-7D69E7 transition"
                >
                  <div className="flex gap-2 items-center">
                    <div className="relative flex items-center justify-center">
                      <img src="images/icons/ellipse_1.svg" alt="ellipse_1" />
                      <img
                        className="absolute"
                        src="images/icons/stairs.svg"
                        alt="stairs"
                      />
                    </div>
                    <div className="text-start">
                      <h1 className="text-11 font-bold text-white">
                        <span>{locale.text_modify}</span>
                      </h1>
                      <h1 className="text-white/30 text-11 font-medium">
                        <span className="mr-1">{locale.desc_modify}</span>
                      </h1>
                    </div>
                    <div className="ml-auto mr-1 w-5 h-5">
                      <img
                        className="w-full h-full rotate-180"
                        src="images/icons/arr_left.svg"
                        alt="arr_left"
                      />
                    </div>
                  </div>
                </button>
              )}
              {inRoom.owner && (
                <>
                  <button className="p-2 rounded-[12px] border border-solid border-white/[0.07] bg-white/10 hover:border-E76969 transition">
                    <div className="flex gap-2 items-center">
                      <div className="relative flex items-center justify-center">
                        <img src="images/icons/lock.svg" alt="lock" />
                      </div>
                      <div className="text-start">
                        <h1 className="text-11 font-bold text-white">
                          {locale.text_security_system}
                        </h1>
                        <h1 className="text-white/30 text-11 font-medium">
                          <span className="mr-1">
                            {locale.desc_security_system}
                          </span>
                        </h1>
                      </div>
                      <div className="ml-auto mr-1 w-5 h-5">
                        <img
                          className="w-full h-full"
                          src="images/icons/ellipse_colored.svg"
                          alt="ellipse_colored"
                        />
                      </div>
                    </div>
                  </button>
                  <button
                    onClick={handleUpdateLights}
                    className="p-2 rounded-[12px] border border-solid border-white/[0.07] bg-white/10 hover:border-BEE769 transition"
                  >
                    <div className="flex gap-2 items-center">
                      <div className="relative flex items-center justify-center">
                        <img src="images/icons/ellipse_2.svg" alt="ellipse_2" />
                        <img
                          className="absolute"
                          src="images/icons/bell.svg"
                          alt="bell"
                        />
                      </div>
                      <div className="text-start">
                        <h1 className="text-11 font-bold text-white">
                          {locale.text_option_lights}
                        </h1>
                        <h1 className="text-white/30 text-11 font-medium">
                          <span className="mr-1">
                            {locale.desc_option_lights}
                          </span>
                        </h1>
                      </div>
                      <div className="ml-auto mr-1 w-5 h-5">
                        <img
                          className="w-full h-full"
                          src={`images/icons/ellipse_${
                            inRoom.options.lights ? "colored" : "4"
                          }.svg`}
                          alt="ellipse"
                        />
                      </div>
                    </div>
                  </button>
                  <button
                    onClick={handlOpenCameras}
                    className="p-2 rounded-[12px] border border-solid border-white/[0.07] bg-white/10 hover:border-69E7AA transition"
                  >
                    <div className="flex gap-2 items-center">
                      <div className="relative flex items-center justify-center">
                        <img src="images/icons/ellipse_3.svg" alt="ellipse_3" />
                        <BiSolidCctv className="text-69E7AA absolute" />
                      </div>
                      <div className="text-start">
                        <h1 className="text-11 font-bold text-white">
                          {locale.text_cctv}
                        </h1>
                        <h1 className="text-white/30 text-11 font-medium">
                          <span className="mr-1">{locale.desc_cctv}</span>
                        </h1>
                      </div>
                      <div className="ml-auto mr-1 w-5 h-5">
                        <img
                          className="w-full h-full rotate-180"
                          src="images/icons/arr_left.svg"
                          alt="arr_left"
                        />
                      </div>
                    </div>
                  </button>
                  <button
                    onDoubleClick={handleExitRoom}
                    className="p-2 rounded-[12px] border border-solid border-white/[0.07] bg-white/10 hover:border-E76969 transition"
                  >
                    <div className="flex gap-2 items-center">
                      <div className="relative flex items-center justify-center">
                        <img src="images/icons/lock.svg" alt="lock" />
                      </div>
                      <div className="text-start">
                        <h1 className="text-11 font-bold text-white">
                          {locale.text_exit_room}
                        </h1>
                        <h1 className="text-white/30 text-11 font-medium">
                          <span className="mr-1">{locale.desc_exit_room}</span>
                        </h1>
                      </div>
                      <div className="ml-auto mr-1 w-5 h-5">
                        <img
                          className="w-full h-full rotate-180"
                          src="images/icons/arr_left.svg"
                          alt="arr_left"
                        />
                      </div>
                    </div>
                  </button>
                </>
              )}
            </div>
          </div>
        </div>
        <div className="col-span-8">
          <div
            className="rounded-[19px] h-full p-4"
            style={{
              background:
                "linear-gradient(238deg, rgba(129, 244, 237, 0.07) 0%, rgba(141, 75, 142, 0.07) 100%)",
            }}
          >
            <div className="mb-3 p-3 rounded-[12px] border border-solid border-white/[0.07] bg-white/10 backdrop-blur">
              <div className="flex gap-2 items-center">
                <div className="relative flex items-center justify-center">
                  <img src="images/icons/ellipse_5.svg" alt="ellipse_5" />
                  <img
                    className="absolute"
                    src="images/icons/key.svg"
                    alt="key"
                  />
                </div>
                <div>
                  <h1 className="text-11 font-bold text-white">
                    {locale.text_permissions}
                  </h1>
                  <h1 className="text-white/30 text-11 font-medium">
                    <span className="mr-1">{locale.desc_permissions}</span>
                  </h1>
                </div>
                <div className="ml-auto mr-1 relative">
                  <img src="images/icons/lock.svg" alt="lock" />
                </div>
              </div>
            </div>
            {inRoom.owner && (
              <div className="mb-3 p-3 rounded-[12px] border border-solid border-white/[0.07] bg-white/10 backdrop-blur">
                <div className="flex gap-2 items-center">
                  <div className="relative flex items-center justify-center">
                    <img src="images/icons/ellipse_3.svg" alt="ellipse_5" />
                    <GrUserAdmin className="absolute ml-1 text-69E785" />
                  </div>
                  <div>
                    <label htmlFor="perm_source_id" className="sr-only" />
                    <input
                      ref={permRef}
                      id="perm_source_id"
                      type="number"
                      placeholder={locale.text_player_id}
                      className="placeholder:text-69E7AA/60 text-white/60 text-11 font-bold ring-0 outline-none p-1 rounded border border-white/[0.07] bg-white/[0.09] text-ellipsis"
                    />
                  </div>
                  <div className="ml-auto mr-1 relative">
                    <button
                      onClick={handleGivePermUser}
                      className="py-1.5 px-3 rounded border border-solid border-69E7AA hover:brightness-110"
                      style={{
                        background:
                          "radial-gradient(177.24% 177.24% at 50% 50%, rgba(105, 231, 170, 0.50) 0%, rgba(0, 0, 0, 0.00) 100%)",
                      }}
                    >
                      <h1 className="text-69E7AA text-11 font-bold uppercase">
                        {locale.text_add}
                      </h1>
                    </button>
                  </div>
                </div>
              </div>
            )}
            <hr className="mb-2 border-white/[0.07]" />
            <div className="w-full flex flex-col gap-3 overflow-auto scrollbar-hide">
              {inRoom.permissions.map((mate, i) => (
                <div
                  key={i}
                  className="rounded-[12px] border border-solid border-white/[0.07] bg-white/[0.09] flex items-center p-3 backdrop-blur"
                >
                  <div className="w-1 h-6 rounded-lg bg-69E785 mr-2"></div>
                  <div>
                    <h1 className="text-11 font-bold text-white">
                      {mate.playerName}
                    </h1>
                    <h1 className="text-white/30 text-9 font-medium">
                      {locale.text_guest}
                    </h1>
                  </div>
                  {inRoom.owner && (
                    <div className="ml-auto flex items-center gap-2">
                      <button
                        className="w-10"
                        onClick={handleAuthorizeUser}
                        data-user={mate.user}
                      >
                        <img
                          className="w-full h-full"
                          src={
                            mate.authorized
                              ? "images/icons/auth_room_colored.svg"
                              : "images/icons/auth_room.svg"
                          }
                          alt="auth_room"
                        />
                      </button>
                      <button
                        onClick={handleDeletePermUser}
                        data-user={mate.user}
                      >
                        <img
                          className="w-full h-full"
                          src={"images/icons/remove.svg"}
                          alt="auth_room"
                        />
                      </button>
                    </div>
                  )}
                </div>
              ))}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};
