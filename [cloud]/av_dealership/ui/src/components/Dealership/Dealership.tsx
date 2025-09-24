import { useState, useEffect, lazy, Suspense } from "react";
import { Transition, Box } from "@mantine/core";
import { Navbar } from "./Navbar/Navbar";
import { Header } from "./Header/Header";
import classes from "./style.module.css";

const Overview = lazy(() => import("./Content/Overview/Overview"));
const Auctions = lazy(() => import("./Content/Auctions/Auctions"));
const Bank = lazy(() => import("./Content/Bank/Bank"));
const Employees = lazy(() => import("./Content/Employees/Employees"));
const Orders = lazy(() => import("./Content/Orders/Orders"));
const Financing = lazy(() => import("./Content/Financing/Financing"));
const Showroom = lazy(() => import("./Content/Showroom/Showroom"));
const Rentals = lazy(() => import("./Content/Rentals/Rentals"));
const Warehouse = lazy(() => import("./Content/Warehouse/Warehouse"));
const Settings = lazy(() => import("./Content/Settings/Settings"));
const Preowned = lazy(() => import("./Content/Preowned/Preowned"));

interface Properties {
  close: (type: string) => void;
}

export const Dealership = ({ close }: Properties) => {
  const [loaded, setLoaded] = useState(false);
  const [tab, setTab] = useState("overview");
  const onPressKey = (e: any) => {
    switch (e.code) {
      case "Escape":
        setLoaded(false);
        setTimeout(() => {
          close("dealership");
        }, 200);
        break;
      default:
        break;
    }
  };
  useEffect(() => {
    setTimeout(() => {
      setLoaded(true);
    }, 55);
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
                  {tab == "overview" && <Overview />}
                  {tab == "auctions" && <Auctions />}
                  {tab == "bank" && <Bank />}
                  {tab == "employees" && <Employees />}
                  {tab == "orders" && <Orders />}
                  {tab == "financing" && <Financing />}
                  {tab == "showroom" && <Showroom />}
                  {tab == "rentals" && <Rentals />}
                  {tab == "warehouse" && <Warehouse />}
                  {tab == "preowned" && <Preowned />}
                  {tab == "settings" && <Settings />}
                </Box>
              </Suspense>
            </Box>
          </Box>
        )}
      </Transition>
    </Box>
  );
};
