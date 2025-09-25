import { Box, Tabs, Transition } from "@mantine/core";
import { useEffect, useState, useCallback } from "react";
import { fetchNui, isEnvBrowser } from "../../hooks/useNuiEvents";
import { Financed } from "./Financed";
import { Rented } from "./Rented";
import { ApiRentals } from "../../api/rentals";
import { ApiFinancing } from "../../api/financing";
import { FinancingType, RentalType } from "../../types/types";
import { useRecoilValue } from "recoil";
import { Lang } from "../../recoil/atoms";
import { Loading } from "../Loading";
import classes from "./style.module.css";

interface Properties {
  close: (type: string) => void;
}

export const DebtPanel = ({ close }: Properties) => {
  const lang: any = useRecoilValue(Lang);
  const [loading, setLoading] = useState(true);
  const [loaded, setLoaded] = useState(false);
  const [financed, setFinanced] = useState<FinancingType[]>([]);
  const [rents, setRents] = useState<RentalType[]>([]);
  const [tab, setTab] = useState<"financed" | "rents">("financed");

  const handlePayment = useCallback(async (plates: string, isFull: boolean) => {
    setLoading(true);
    const resp = await fetchNui("av_dealership", "payDebt", {
      plates,
      isFull,
    });
    if (resp) setFinanced(resp);
    setLoading(false);
  }, []);

  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui("av_dealership", "getDebt");
      if (resp) {
        setFinanced(resp.financed);
        setRents(resp.rents);
      } else if (isEnvBrowser()) {
        setFinanced(ApiFinancing);
        setRents(ApiRentals);
      }
      setLoaded(true);
      setTimeout(() => {
        setLoading(false);
      }, 100);
    };

    const onKeyDown = (e: KeyboardEvent) => {
      if (e.code === "Escape") {
        setLoaded(false);
        setTimeout(() => close("debt"), 200);
      }
    };

    fetchData();
    window.addEventListener("keydown", onKeyDown);
    return () => window.removeEventListener("keydown", onKeyDown);
  }, [close]);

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
          <Box className={classes.box} p="md" style={styles}>
            <Tabs
              variant="default"
              value={tab}
              onChange={(value) => setTab(value as "financed" | "rents")}
              color="teal.3"
            >
              <Tabs.List>
                <Tabs.Tab
                  value="financed"
                  c={tab === "financed" ? "white" : "gray.5"}
                  fw={500}
                >
                  {lang.financed_tab}
                </Tabs.Tab>
                <Tabs.Tab
                  value="rents"
                  c={tab === "rents" ? "white" : "gray.5"}
                  fw={500}
                >
                  {lang.rents_tab}
                </Tabs.Tab>
              </Tabs.List>
            </Tabs>

            {!loading ? (
              tab === "financed" ? (
                <Financed
                  data={financed}
                  lang={lang}
                  handlePayment={handlePayment}
                />
              ) : (
                <Rented data={rents} lang={lang} />
              )
            ) : (
              <Loading />
            )}
          </Box>
        )}
      </Transition>
    </Box>
  );
};
