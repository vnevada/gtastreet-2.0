import { atom } from "recoil";
import {
  DealerInfoType,
  PermissionsType,
  ImportingType,
  VehicleType,
  SelectType,
  AuctionCard,
} from "../types/types";
import { isEnvBrowser } from "../hooks/useNuiEvents";
import { ApiDealership, ApiPermissions } from "../api/api";
import { emptyVehicle } from "../api/vehicle";

export const Lang = atom<Object>({
  key: "lang",
  default: {},
});

export const Permissions = atom<PermissionsType>({
  key: "permissions",
  default: isEnvBrowser() ? ApiPermissions : {},
});

export const DealerInfo = atom<DealerInfoType>({
  key: "dealership",
  default: ApiDealership,
});

export const ImportState = atom<ImportingType>({
  key: "import",
  default: {
    state: false,
    messages: [],
  },
});

export const AllVehicles = atom<VehicleType[]>({
  key: "vehicles",
  default: [],
});

export const allCategories = atom<SelectType[]>({
  key: "allCategories",
  default: [],
});

export const AllAuctions = atom<AuctionCard[]>({
  key: "allAuctions",
  default: [],
});

export const ShowroomCard = atom<VehicleType>({
  key: "showroomCard",
  default: emptyVehicle,
});

export const TestDrive = atom<boolean | undefined>({
  key: "testDrive",
  default: false,
});

export const TimerSeconds = atom<number>({
  key: "timer",
  default: 60,
});
