import { useRecoilState, useSetRecoilState } from "recoil";
import { useNuiEvent } from "../hooks/useNuiEvents";
import { AllAuctions, DealerInfo, TimerSeconds } from "../recoil/atoms";
import { AuctionCard } from "../types/types";

export const Listeners = () => {
  const [dealer, setDealer] = useRecoilState(DealerInfo);
  const setAuctions = useSetRecoilState(AllAuctions);
  const setSeconds = useSetRecoilState(TimerSeconds);
  useNuiEvent("funds", (data: number) => {
    setDealer({ ...dealer, funds: data });
  });
  useNuiEvent("auctions", (data: AuctionCard[]) => {
    setAuctions(data);
  });
  useNuiEvent("permissions", (permissions: any) => {
    setDealer({ ...dealer, permissions });
  });
  useNuiEvent("updateTimer", (time: number) => {
    setSeconds(time);
  });
  return null;
};
