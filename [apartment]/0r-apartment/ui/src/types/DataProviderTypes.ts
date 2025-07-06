import {
  AppTypes,
  FurnitureItemsProps,
  FurnitureProps,
  InRoomTypes,
  OwnedFurnitureProps,
  RoomTypes,
  WallColorTypes,
} from "./BasicTypes";

export type PlayerProfileProps = {
  rooms: InRoomTypes[];
  characterName: string;
};

export type DataContextProps = {
  defaultRooms: RoomTypes[];
  runningApp: AppTypes;
  setRunningApp: React.Dispatch<React.SetStateAction<AppTypes>>;
  Apps: AppTypes[];
  availableRooms: RoomTypes[];
  PlayerProfile: PlayerProfileProps;
  purchaseApartmentRoom: (day: number, room: RoomTypes) => Promise<boolean>;
  inRoom: InRoomTypes;
  wallColors: WallColorTypes[];
  furnitureItems: FurnitureItemsProps;
  furnituresSave: () => void;
  ownedFurnitures: OwnedFurnitureProps[];
  buyNewFurniture: (furniture: FurnitureProps) => Promise<boolean>;
  previewFurniture: (furniture: FurnitureProps) => Promise<boolean>;
  reSellFurniture: (furniture: OwnedFurnitureProps) => Promise<boolean>;
  ownedFurniturePlaceGround: (
    furniture: OwnedFurnitureProps,
    category: string
  ) => Promise<boolean>;
  ownedFurniturePutInStorage: (
    furniture: OwnedFurnitureProps
  ) => Promise<boolean>;
  ownedFurnitureEdit: (
    furniture: OwnedFurnitureProps,
    category: string
  ) => Promise<boolean>;
};
