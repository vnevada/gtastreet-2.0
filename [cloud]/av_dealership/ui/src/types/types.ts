export type VehicleInfoStat = {
  name: string;
  value: number;
};

export type VehicleType = {
  seats: number;
  warehouse: boolean;
  brand: string;
  auction: boolean;
  label: string;
  speed: number;
  model: string;
  info: {
    speed: VehicleInfoStat;
    handling: VehicleInfoStat;
    acceleration: VehicleInfoStat;
    braking: VehicleInfoStat;
  };
  speedLabel: string;
  dealerships: string[];
  class: string;
  basePrice: number;
  category: string;
  image?: undefined | string;
  stock: number;
  mods?: any;
  price?: number;
  unit?: string;
  plate?: string;
  photo?: string;
};

export interface PermissionsType {
  [key: string]: boolean;
}

interface InfoData {
  basePrice: number;
  seats: number;
  speed: number;
  class: string;
  dealerships: string[];
}

export interface AuctionCard {
  extraData: {
    speed: number;
    info: {
      speed: {
        name: string;
        value: number;
      };
      handling: {
        name: string;
        value: number;
      };
      braking: {
        name: string;
        value: number;
      };
      acceleration: {
        name: string;
        value: number;
      };
    };
    basePrice: number;
    auction: boolean;
    category: string;
    class: string;
    model: string;
    brand: string;
    label: string;
    seats: number;
    speedLabel: string;
    dealerships: string[];
    warehouse: boolean;
    image?: undefined | string;
    photo?: string;
  };
  model: string;
  category: string;
  seconds: number;
  label: string;
  identifier: string;
  auctionTime: number;
  currentBid: number;
  canBid: boolean;
}

export interface VehicleCard {
  info?: InfoData;
  model: string;
  label: string;
  category: string;
  image?: string | undefined;
}

export interface DealerInfoType {
  open: boolean;
  color: number;
  name: string;
  topVehicle: string;
  topEmployee: {
    name: string;
    monthly: number;
    photo?: string;
  };
  favVehicles: any[];
  todayEarnings: number;
  funds: number;
  preowned: boolean;
  label: string;
  currentMonth: string;
  permissions: {
    isBoss: boolean;
  };
  myIdentifier: string;
  imported: number;
  sprite: number;
  stock: number;
  job: string;
  monthlyRevenue: number;
  charts: ChartsType[];
}

export type BankLog = {
  date: number;
  description: string;
  employee: string;
  amount: number;
  type: "deposit" | "withdraw";
};

export type Employee = {
  name: string;
  photo: string;
  grade: string;
  orders: number;
  sold: number;
  monthly: number;
  total: number;
};

export type SelectType = {
  value: string;
  label: string;
};

type ModalOptions = {
  name?: string;
  type: string;
  image?: string;
  height?: number;
  title?: string;
  default?: string | number | boolean | string[];
  icon?: string;
  style?: React.CSSProperties;
  searchable?: boolean;
  description?: string;
  options?: SelectType[];
  size?: string;
  color?: string;
  disabled?: boolean;
  asterisk?: boolean;
  min?: number;
  decimal?: boolean;
  negative?: boolean;
  zero?: boolean;
  isMoney?: boolean;
};

export type ModalType = {
  state: boolean;
  info: {
    title?: string;
    options: ModalOptions[];
    button?: string;
    extraData?: any;
  };
};

type VehicleData = {
  model: string;
  label: string;
  image?: string | undefined;
  amount: number;
};

export type OrdersType = {
  identifier: string;
  employee: string | boolean;
  employeeIdentifier: string | boolean;
  started: number | boolean;
  vehicles: VehicleData[];
  created: number;
};

export type ImportingType = {
  state: boolean;
  messages: string[];
};

export type SellContractType = {
  model: string;
  price: number;
  payments: number;
  playerId?: number;
  preOwned?: boolean;
  plates?: string;
  phone?: number | string;
};

export type ChartsType = {
  date: string;
  sells: number;
  rentals: number;
  imports: number;
  buys: number;
};

export type RentalType = {
  customer: string;
  identifier: string;
  dealership: string;
  plates: string;
  vehicle: string;
  sellerName: string;
  days: number;
  rented: string;
  expires: string;
  paid: number;
  preowned?: boolean;
};

export type FinancingType = {
  customer: string;
  identifier: string;
  phone: string;
  vehicle: string;
  plates: string;
  sellerName: string;
  status: string;
  paid: number;
  totalPrice: number;
  lastPayment: string;
  days: number;
  payments: number;
  color?: string;
  type: string;
};
