export interface DealerZones {
  truckSpawn: any[];
  managementCoords: any[];
  testCoords: any[];
  financeDesk: any[];
  showroom: any[];
  buyZone: any[];
}

export type DealerZoneKey = keyof DealerZones;

export interface ZoneType {
  zoneType: DealerZoneKey;
  title: string;
  description: string;
}

export interface DealerType {
  label?: string;
  job: string;
  truckSpawn: any[];
  managementCoords: any[];
  testCoords: any[];
  financeDesk: any[];
  showroom: any[];
  buyZone: any[];
  preowned: boolean;
  color: number;
  sprite: number;
  accounts: string[];
}
