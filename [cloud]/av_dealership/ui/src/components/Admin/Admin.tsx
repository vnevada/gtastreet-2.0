import { useState, useEffect, Suspense, lazy } from "react";
import { Box, Transition } from "@mantine/core";
import { Header } from "./Header/Header";
import { Navbar } from "./Navbar/Navbar";
import { fetchNui } from "../../hooks/useNuiEvents";
import { useSetRecoilState } from "recoil";
import { AllVehicles } from "../../recoil/atoms";
import classes from "./style.module.css";

const Dealerships = lazy(() => import("./Dealerships/Dealerships"));
const Auctions = lazy(() => import("./Auctions/Auctions"));
const Warehouse = lazy(() => import("./Warehouse/Warehouse"));
const Vehicles = lazy(() => import("./Vehicles/Vehicles"));

interface Properties {
  close: (type: string) => void;
}

export const Admin = ({ close }: Properties) => {
  const setVehicles = useSetRecoilState(AllVehicles);
  const [loaded, setLoaded] = useState(false);
  const [tab, setTab] = useState("dealerships");

  const onPressKey = (e: any) => {
    switch (e.code) {
      case "Escape":
        setLoaded(false);
        setTimeout(() => {
          close("admin");
        }, 200);
        break;
      default:
        break;
    }
  };
  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui("av_dealership", "getAllVehicles");
      if (resp) {
        setVehicles(resp);
      }
      setTimeout(() => {
        setLoaded(true);
      }, 55);
    };
    fetchData();
    window.addEventListener("keydown", onPressKey);
    return () => {
      window.removeEventListener("keydown", onPressKey);
    };
  }, []);
  return (
    <Box className={classes.container}>
      <Transition
        mounted={loaded}
        transition="fade-down"
        duration={500}
        exitDuration={500}
        timingFunction="ease"
      >
        {(styles) => (
          <Box style={styles} className={classes.box}>
            <Header />
            <Box className={classes.main}>
              <Navbar tab={tab} setTab={setTab} />
              <Suspense fallback={<></>}>
                <Box className={classes.content} p="md">
                  {tab === "dealerships" && <Dealerships />}
                  {tab === "auctions" && <Auctions />}
                  {tab === "warehouse" && <Warehouse />}
                  {tab === "vehicles" && <Vehicles />}
                </Box>
              </Suspense>
            </Box>
          </Box>
        )}
      </Transition>
    </Box>
  );
};
