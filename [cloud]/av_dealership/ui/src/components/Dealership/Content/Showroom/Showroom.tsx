import { Group, Text, ScrollArea, Grid } from "@mantine/core";
import { useRecoilValue } from "recoil";
import { DealerInfo, Lang } from "../../../../recoil/atoms";
import { useViewportSize } from "@mantine/hooks";
import { useEffect, useState } from "react";
import { fetchNui, isEnvBrowser } from "../../../../hooks/useNuiEvents";
import { Loading } from "../../../Loading";
import { ApiSlots } from "../../../../api/showroom";
import { SlotType } from "./types";
import { ApiVehicles } from "../../../../api/vehiclelist";
import { SelectType } from "../../../../types/types";
import global from "../../../global.module.css";
import { FeaturesCard } from "./Card";
import { parseRGB } from "../../../../hooks/useRgb";

const Showroom = () => {
  const lang: any = useRecoilValue(Lang);
  const { name } = useRecoilValue(DealerInfo);
  const { height } = useViewportSize();
  const [loaded, setLoaded] = useState(false);
  const [vehicleList, setVehicleList] = useState<SelectType[]>([]);
  const [slots, setSlots] = useState<SlotType[]>([]);

  const handleSlot = async (identifier: string, model: null | string) => {
    const resp = await fetchNui("av_dealership", "handleSlot", {
      identifier,
      model,
      name,
    });
    if (resp) setSlots(resp);
  };
  const handleColor = (identifier: string, color: string, save: boolean) => {
    const updated = slots.map((slot) =>
      slot.identifier === identifier ? { ...slot, color } : slot
    );
    setSlots(updated);
    if (save) {
      const rgb = parseRGB(color);
      fetchNui("av_dealership", "updateColor", {
        name,
        identifier,
        color: rgb,
      });
    }
  };
  const handlePrice = async (identifier: string, price: number | undefined) => {
    const resp = await fetchNui("av_dealership", "setPrice", {
      name,
      identifier,
      price,
    });
    if (resp) setSlots(resp);
  };
  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui("av_dealership", "getShowroom", name);
      if (resp) {
        setVehicleList(resp.vehicles);
        setSlots(resp.slots);
      } else {
        if (isEnvBrowser()) {
          setSlots(ApiSlots);
          setVehicleList(ApiVehicles);
        }
      }
      setTimeout(() => {
        setLoaded(true);
      }, 200);
    };
    fetchData();
  }, []);

  if (!loaded) return <Loading />;
  return (
    <>
      <Group
        bg="#202124"
        p="sm"
        style={{
          borderRadius: "6px",
          border: "solid 1px rgba(255,255,255,0.1)",
        }}
      >
        <Text
          fz="lg"
          c="white"
          fw={500}
          lts={1}
        >{`${slots.length} ${lang.showroom_title}`}</Text>
      </Group>
      <ScrollArea
        classNames={global}
        offsetScrollbars
        h={height > 900 ? `calc(90%)` : `calc(85%)`}
        type="hover"
        scrollbars="y"
        scrollbarSize={6}
        mt="md"
      >
        <Grid>
          {slots.map((slot) => (
            <Grid.Col span={3} miw={265} maw={265}>
              <FeaturesCard
                data={slot}
                lang={lang}
                allVehicles={vehicleList}
                handleColor={handleColor}
                handleSlot={handleSlot}
                handlePrice={handlePrice}
              />
            </Grid.Col>
          ))}
        </Grid>
      </ScrollArea>
    </>
  );
};

export default Showroom;
