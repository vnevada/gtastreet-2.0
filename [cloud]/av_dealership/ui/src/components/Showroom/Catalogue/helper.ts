import { SelectType, VehicleType } from "../../../types/types";

export const getVehiclesInDealership = <T extends Record<string, VehicleType>>(
  vehicles: T,
  dealership: string,
  allCategories: SelectType[]
) => {
  const filteredVehiclesArray = Object.entries(vehicles)
    .filter(([_, vehicle]) => vehicle.dealerships.includes(dealership))
    .map(([_, vehicle]) => vehicle);

  const usedCategories = new Set(
    filteredVehiclesArray.map((vehicle) => vehicle.category)
  );

  const matchedCategories = allCategories
    .filter((cat) => usedCategories.has(cat.value))
    .sort((a, b) => a.label.localeCompare(b.label));

  return {
    vehicles: filteredVehiclesArray,
    categories: matchedCategories,
  };
};
