export type SlotType = {
  identifier: string;
  label: string;
  category: string;
  model: string;
  info: {
    basePrice: number;
    seats: number;
    speed: number;
    class: string;
  };
  color?: any;
  image?: string | boolean;
  photo?: string;
  price?: number;
};
