import { VehicleType } from "../types/types";

export const emptyVehicle: VehicleType = {
  warehouse: false,
  auction: false,
  model: "",
  speedLabel: "",
  dealerships: [],
  basePrice: 0,
  category: "",
  stock: 0,
  class: "B",
  unit: "mph",
  label: "INVETERO COQUETTE D10",
  info: {
    speed: { name: "Speed", value: 6.3 },
    handling: { name: "Handling", value: 8.08406695892015 },
    braking: { name: "Braking", value: 6.58498062825463 },
    acceleration: { name: "Acceleration", value: 3.03200011074543 },
  },
  speed: 90,
  seats: 2,
  brand: "Coil",
  price: 123,
};
