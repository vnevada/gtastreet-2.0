import "@mantine/core/styles.css";
import "./app.css";
import { useState, useEffect } from "react";
import { MantineProvider } from "@mantine/core";
import { fetchNui, isEnvBrowser, useNuiEvent } from "./hooks/useNuiEvents";
import { Dealership } from "./components/Dealership/Dealership";
import { getLang } from "./hooks/getLang";
import { useSetRecoilState } from "recoil";
import {
  allCategories,
  DealerInfo,
  Lang,
  ShowroomCard,
  TestDrive,
  TimerSeconds,
} from "./recoil/atoms";
import { Admin } from "./components/Admin/Admin";
import { Creator } from "./components/Creator/Creator";
import { DealerInfoType, SelectType } from "./types/types";
import { Listeners } from "./components/Listeners";
import { Showroom } from "./components/Showroom/Showroom";
import { DebtPanel } from "./components/Debt/DebtPanel";
import { TimerPanel } from "./components/Timer/Timer";

interface Properties {
  type: string;
  state: boolean;
  categories?: SelectType[];
  dealership?: DealerInfoType;
  stats: any;
  testDrive?: boolean;
  seconds?: number;
}

const App = () => {
  const setLang = useSetRecoilState(Lang);
  const setCategories = useSetRecoilState(allCategories);
  const setDealership = useSetRecoilState(DealerInfo);
  const setShowroomCard = useSetRecoilState(ShowroomCard);
  const setTestDrive = useSetRecoilState(TestDrive);
  const setSeconds = useSetRecoilState(TimerSeconds);
  const [showDealership, setShowDealership] = useState(isEnvBrowser());
  const [showAdmin, setShowAdmin] = useState(false);
  const [showCreator, setShowCreator] = useState(false);
  const [showroom, setShowroom] = useState(false);
  const [showDebt, setShowDebt] = useState(false);
  const [showTimer, setShowTimer] = useState(false);

  useNuiEvent("show", (data: Properties) => {
    switch (data.type) {
      case "admin":
        setShowAdmin(data.state);
        break;
      case "creator":
        setShowCreator(data.state);
        break;
      case "dealership":
        if (data.categories) {
          setCategories(data.categories);
        }
        if (data.dealership) {
          setDealership(data.dealership);
        }
        setShowDealership(data.state);
        break;
      case "showroom":
        if (data.stats) {
          setShowroomCard(data.stats);
        }
        setTestDrive(data.testDrive);
        setShowroom(data.state);
        break;
      case "debt":
        setShowDebt(data.state);
        break;
      case "timer":
        setShowTimer(data.state);
        if (data.seconds) {
          setSeconds(data.seconds);
        }
        break;
      default:
        break;
    }
  });
  const handleClose = (type: string) => {
    switch (type) {
      case "admin":
        setShowAdmin(false);
        break;
      case "creator":
        setShowCreator(false);
        break;
      case "dealership":
        setShowDealership(false);
        break;
      case "debt":
        setShowDebt(false);
        break;
      default:
        break;
    }
    fetchNui("av_dealership", "close");
  };
  useEffect(() => {
    const fetchLang = async () => {
      const lang = await getLang();
      setLang(lang);
    };
    fetchLang();
  }, []);

  return (
    <MantineProvider defaultColorScheme="dark">
      {showDealership && <Dealership close={handleClose} />}
      {showAdmin && <Admin close={handleClose} />}
      {showCreator && <Creator />}
      {showroom && <Showroom setShowroom={setShowroom} />}
      {showDebt && <DebtPanel close={handleClose} />}
      {showTimer && <TimerPanel />}
      <Listeners />
    </MantineProvider>
  );
};

export default App;
