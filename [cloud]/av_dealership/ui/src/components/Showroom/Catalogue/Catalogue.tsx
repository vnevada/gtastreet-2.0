import "@mantine/carousel/styles.css";
import { useEffect, useState } from "react";
import { Carousel } from "@mantine/carousel";
import {
  Box,
  Stack,
  TextInput,
  ScrollArea,
  Text,
  Group,
  Image,
  Card,
  Transition,
  Kbd,
} from "@mantine/core";
import { IconSearch } from "@tabler/icons-react";
import { fetchNui, isEnvBrowser } from "../../../hooks/useNuiEvents";
import { ApiCategories } from "../../../api/api";
import { SelectType, VehicleType } from "../../../types/types";
import { ApiWarehouse } from "../../../api/warehouse";
import { Loading } from "../../Loading";
import { getVehiclesInDealership } from "./helper";
import classes from "./style.module.css";
import { useRecoilValue } from "recoil";
import { Lang } from "../../../recoil/atoms";

interface Properties {
  slot: { dealership: string; identifier: string };
  close: () => void;
}

export const Catalogue = ({ slot, close }: Properties) => {
  const lang: any = useRecoilValue(Lang);
  const [loaded, setLoaded] = useState(false);
  const [loading, setLoading] = useState(true);
  const [categories, setCategories] = useState<SelectType[]>([]);
  const [allVehicles, setAllVehicles] = useState<VehicleType[]>([]);
  const [filtered, setFiltered] = useState<VehicleType[]>([]);
  const [category, setCategory] = useState<null | string>(null);

  const handleSearch = (input: string) => {
    const search = input.toLowerCase();
    const res = allVehicles.filter(
      (item) =>
        (item.label ? item.label.toLowerCase().includes(search) : false) ||
        (item.model ? item.model.toLowerCase().includes(search) : false)
    );
    setFiltered(res);
  };
  const handleCategory = async (element: { name: string; label: string }) => {
    setLoading(true);
    if (category == element.name) {
      setCategory(null);
      setFiltered(allVehicles.slice(0, 100));
      setLoading(false);
      return;
    }
    const res = allVehicles.filter(
      (vehicle) => vehicle.category === element.name
    );
    setFiltered(res);
    setCategory(element.name);
    setLoading(false);
  };

  const handleVehicle = (model: string) => {
    fetchNui("av_dealership", "setModel", {
      model,
      identifier: slot.identifier,
      dealership: slot.dealership,
    });
  };
  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui(
        "av_dealership",
        "getCatalogue",
        slot.dealership
      );
      if (resp) {
        const data = getVehiclesInDealership(
          resp.allVehicles,
          slot.dealership,
          resp.categories
        );
        setCategories(data.categories);
        setAllVehicles(data.vehicles);
        setFiltered(data.vehicles.slice(0, 100));
      } else {
        if (isEnvBrowser()) {
          setCategories(ApiCategories);
          setAllVehicles(ApiWarehouse);
          setFiltered(ApiWarehouse);
        }
      }
    };
    setTimeout(() => {
      setLoaded(true);
      fetchData();
      setLoading(false);
    }, 200);
    const onKeyDown = (e: KeyboardEvent) => {
      if (e.code === "Escape") {
        setLoaded(false);
        setTimeout(() => close(), 200);
      }
    };
    window.addEventListener("keydown", onKeyDown);
    return () => window.removeEventListener("keydown", onKeyDown);
  }, []);

  return (
    <Transition
      mounted={loaded}
      transition="fade-left"
      duration={250}
      exitDuration={250}
      timingFunction="ease"
    >
      {(styles) => (
        <Box className={classes.wrapper} style={styles}>
          <Stack className={classes.box} p="md" gap="xs" style={styles}>
            <Text
              className={classes.name}
              c="cyan.3"
              fz="2.35rem"
              tt="uppercase"
              ff="Teko, sans-serif"
              fw={500}
            >
              {lang.catalogue}
            </Text>
            <Carousel
              slideSize="auto"
              slideGap="sm"
              emblaOptions={{
                align: "start",
                slidesToScroll: 3,
              }}
              withControls={false}
            >
              {categories.map((element) => (
                <Carousel.Slide key={element.value}>
                  <Text
                    fz="md"
                    fw={600}
                    c={category == element.value ? `cyan` : `gray`}
                    style={{
                      textShadow: "1px 1px 2px rgba(0,0,0,0.1)",
                      cursor: "pointer",
                    }}
                    onClick={() => {
                      handleCategory({
                        name: element.value,
                        label: element.label,
                      });
                    }}
                    truncate
                  >
                    {element.label}
                  </Text>
                </Carousel.Slide>
              ))}
            </Carousel>
            <TextInput
              leftSection={
                <IconSearch
                  style={{ height: "14px", width: "14px" }}
                  color="rgba(255,255,255,0.5)"
                />
              }
              placeholder={lang.search}
              styles={{
                input: {
                  backgroundColor: "rgba(255,255,255,0.1)",
                  border: "solid 1px rgba(255, 255, 255, 0.25)",
                },
                label: {
                  color: "white",
                },
              }}
              classNames={{
                input: classes.input,
              }}
              size="xs"
              onChange={(e) => {
                handleSearch(e.target.value);
              }}
            />
            <ScrollArea
              offsetScrollbars
              h={500}
              type="hover"
              scrollbars="y"
              scrollbarSize={6}
            >
              {loading ? (
                <Loading />
              ) : (
                <Stack gap="xs">
                  {filtered.map((vehicle) => (
                    <Card
                      className={classes.card}
                      onClick={() => {
                        handleVehicle(vehicle.model);
                      }}
                    >
                      <Group justify="space-between">
                        <Image
                          src={
                            vehicle.image
                              ? vehicle.image
                              : vehicle.photo
                              ? vehicle.photo
                              : `https://docs.fivem.net/vehicles/${vehicle.model}.webp`
                          }
                          mah={30}
                          w={65}
                          fallbackSrc="./vehicle_default.png"
                          fit="scale-down"
                        />
                        <Text c="gray.1" truncate>
                          {vehicle.label}
                        </Text>
                      </Group>
                    </Card>
                  ))}
                </Stack>
              )}
            </ScrollArea>
          </Stack>
          <Group gap="xs" mt="xs">
            <Kbd pl="xs" pr="xs" className={classes.kbd} c="gray.1">
              {lang.close_key}
            </Kbd>
            <Text fw={600} c="gray.1" fz="sm">
              {lang.close_catalogue}
            </Text>
          </Group>
        </Box>
      )}
    </Transition>
  );
};
