export type AppTypes = "app_apartment" | string | null;

export type RoomTypes = {
  floor: number;
  room_id: number;
  label: string;
  price: number;
  daily_price: number;
};

export type WallColorTypes = { id: number; color: string };

export type FurnitureProps = {
  model: string;
  label: string;
  price: number;
};

export type FurnitureItemsProps = {
  [category: string]: {
    placeOnGround: boolean;
    label: string;
    items: FurnitureProps[];
  };
};

export type OwnedFurnitureProps = FurnitureProps & {
  index: number;
  isPlaced: boolean;
  objectId: number;
  model: string;
};

export type InRoomTypes = {
  apartment_id: number;
  life_time: boolean;
  owner_name: string;
  options: {
    lights: boolean;
  };
  permissions: {
    user: string;
    playerName: string;
    authorized: boolean;
  }[];
  furnitures: OwnedFurnitureProps[];
  due_date: number;
  owner: boolean;
  guest: boolean;
  authorized: boolean;
} & RoomTypes;
