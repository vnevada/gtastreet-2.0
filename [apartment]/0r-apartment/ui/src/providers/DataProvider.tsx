import React, { createContext, useState } from "react";
import {
  DataContextProps,
  PlayerProfileProps,
} from "../types/DataProviderTypes";
import {
  AppTypes,
  FurnitureItemsProps,
  FurnitureProps,
  InRoomTypes,
  OwnedFurnitureProps,
  RoomTypes,
  WallColorTypes,
} from "../types/BasicTypes";
import { useNuiEvent } from "../hooks/useNuiEvent";
import { fetchNui } from "../utils/fetchNui";
import { isEnvBrowser } from "../utils/misc";

export const DataCtx = createContext<DataContextProps>({} as DataContextProps);

export const DataProvider: React.FC<{ children: React.ReactNode }> = ({
  children,
}) => {
  const [isLoading, setIsLoading] = useState<boolean>(false);
  const [PlayerProfile, setPlayerProfile] = useState<PlayerProfileProps>(
    {} as PlayerProfileProps
  );
  const [Apps, setApps] = useState<AppTypes[]>(["app_apartment"]);
  const [runningApp, setRunningApp] = useState<AppTypes>(null);
  const [inRoom, setInRoom] = useState<InRoomTypes>({} as InRoomTypes);
  const [wallColors, setWallColors] = useState<WallColorTypes[]>([]);
  const [defaultRooms, setDefaultRooms] = useState<RoomTypes[]>([]);
  const [availableRooms, setAvailableRooms] = useState([] as RoomTypes[]);
  const [furnitureItems, setFurnitureItems] = useState<FurnitureItemsProps>(
    {} as FurnitureItemsProps
  );
  const [ownedFurnitures, setOwnedFurnitures] = useState<OwnedFurnitureProps[]>(
    []
  );

  useNuiEvent("ui:setWallColors", setWallColors);
  useNuiEvent("ui:setInRoom", (room: InRoomTypes) => {
    if (!room) {
      setInRoom({} as InRoomTypes);
      return;
    }
    setInRoom(room);
    if (room.furnitures) setOwnedFurnitures(room.furnitures);
  });
  useNuiEvent("ui:setPlayerProfile", setPlayerProfile);
  useNuiEvent("ui:setPlayerRooms", (newRooms) => {
    setPlayerProfile((prev) => {
      return {
        ...prev,
        rooms: newRooms,
      };
    });
  });
  useNuiEvent("ui:installApps", setApps);
  useNuiEvent("ui:runApp", setRunningApp);
  useNuiEvent("ui:setDefaultRooms", setDefaultRooms);
  useNuiEvent("ui:setAvailableRooms", (soldRooms: RoomTypes[]) => {
    const soldRoomIds = soldRooms.map((room) => room.room_id);
    const updatedAvailableRooms = defaultRooms.filter(
      (room) => !soldRoomIds.includes(room.room_id)
    );
    setAvailableRooms(updatedAvailableRooms);
  });
  useNuiEvent("ui:setFurnitureItems", setFurnitureItems);
  useNuiEvent("ui:setOwnedFurnitures", setOwnedFurnitures);
  useNuiEvent("ui:InstallExtraApp", (app) => {
    const updatedApps = [...Apps];
    if (!updatedApps.includes(app)) {
      setApps((prevApps) => [...prevApps, app]);
    }
  });

  const purchaseApartmentRoom = async (rentDay: number, room: RoomTypes) => {
    if (isLoading) return true;
    setIsLoading(true);
    const response = await fetchNui(
      "nui:purchaseApartmentRoom",
      {
        rentDay: rentDay,
        roomId: room.room_id,
      },
      true
    );
    setIsLoading(false);
    return response;
  };

  const furnituresSave = () => {
    fetchNui("nui:closeDecorationMode", null, true);
  };

  const buyNewFurniture = async (furniture: FurnitureProps) => {
    if (isLoading || isEnvBrowser()) return true;
    setIsLoading(true);
    await fetchNui("nui:buyNewFurniture", furniture);
    setIsLoading(false);
    return true;
  };

  const previewFurniture = async (furniture: FurnitureProps) => {
    if (isLoading || isEnvBrowser()) return true;
    setIsLoading(true);
    await fetchNui("nui:previewFurniture", furniture);
    setIsLoading(false);
    return true;
  };

  const reSellFurniture = async (furniture: FurnitureProps) => {
    if (isLoading || isEnvBrowser()) return true;
    setIsLoading(true);
    await fetchNui("nui:reSellFurniture", furniture);
    setIsLoading(false);
    return true;
  };

  const ownedFurniturePlaceGround = async (
    furniture: FurnitureProps,
    selectedCategory: string
  ) => {
    if (isLoading || isEnvBrowser()) return true;
    setIsLoading(true);
    await fetchNui("nui:ownedFurniturePlaceGround", {
      furniture: furniture,
      selectedCategory: selectedCategory,
    });
    setIsLoading(false);
    return true;
  };

  const ownedFurniturePutInStorage = async (furniture: FurnitureProps) => {
    if (isLoading || isEnvBrowser()) return true;
    setIsLoading(true);
    await fetchNui("nui:ownedFurniturePutInStorage", furniture);
    setIsLoading(false);
    return true;
  };

  const ownedFurnitureEdit = async (
    furniture: FurnitureProps,
    selectedCategory: string
  ) => {
    if (isLoading || isEnvBrowser()) return true;
    setIsLoading(true);
    await fetchNui("nui:ownedFurnitureEdit", {
      furniture: furniture,
      selectedCategory: selectedCategory,
    });
    setIsLoading(false);
    return true;
  };

  const value = {
    runningApp,
    setRunningApp,
    Apps,
    availableRooms,
    PlayerProfile,
    purchaseApartmentRoom,
    inRoom,
    wallColors,
    furnitureItems,
    furnituresSave,
    ownedFurnitures,
    buyNewFurniture,
    previewFurniture,
    reSellFurniture,
    ownedFurniturePlaceGround,
    ownedFurniturePutInStorage,
    ownedFurnitureEdit,
    defaultRooms,
  };

  return <DataCtx.Provider value={value}>{children}</DataCtx.Provider>;
};
