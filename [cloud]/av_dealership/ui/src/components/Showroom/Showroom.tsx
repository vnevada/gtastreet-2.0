import {
  Box,
  Text,
  Group,
  Stack,
  Center,
  Transition,
  Flex,
  Kbd,
} from "@mantine/core";
import { IconGauge, IconUsers } from "@tabler/icons-react";
import { useRecoilValue } from "recoil";
import { Lang, ShowroomCard, TestDrive } from "../../recoil/atoms";
import classes from "./style.module.css";
import { StatsBar } from "./StatsBar";
import { useEffect, useState } from "react";
import { truncateText } from "../../hooks/truncateText";
import { fetchNui, isEnvBrowser, useNuiEvent } from "../../hooks/useNuiEvents";
import { Catalogue } from "./Catalogue/Catalogue";
import { Loading } from "../Loading";

interface Properties {
  setShowroom: (state: boolean) => void;
}

export const Showroom = ({ setShowroom }: Properties) => {
  const stats = useRecoilValue(ShowroomCard);
  const testDrive = useRecoilValue(TestDrive);
  const [loading, setLoading] = useState(false);
  const lang: any = useRecoilValue(Lang);
  const [slot, setSlot] = useState({
    dealership: "",
    identifier: "",
  });
  const [showCatalogue, setShowCatalogue] = useState(isEnvBrowser());
  const [loaded, setLoaded] = useState(false);
  const [opacity, setOpacity] = useState(0);

  const close = async () => {
    setLoading(true);
    setShowCatalogue(false);
    const { identifier } = slot;
    await fetchNui("av_dealership", "closeCatalogue", identifier);
    setLoading(false);
  };
  useNuiEvent("unloadCard", () => {
    setTimeout(() => {
      setLoaded(false);
      let current = 1.0;
      const duration = 200;
      const interval = 20;
      const steps = duration / interval;
      const decrement = 1 / steps;
      const fadeOut = setInterval(() => {
        current -= decrement;
        setOpacity(Math.max(current, 0.0));
        if (current <= 0.0) {
          clearInterval(fadeOut);
          setShowroom(false);
        }
      }, interval);
    }, 100);
  });
  useNuiEvent(
    "openCatalogue",
    (data: { dealership: string; identifier: string }) => {
      setSlot(data);
      setShowCatalogue(true);
    }
  );
  useEffect(() => {
    setTimeout(() => {
      setLoaded(true);
      let current = 0.0;
      const duration = 200;
      const interval = 20;
      const steps = duration / interval;
      const increment = 1 / steps;
      const fadeIn = setInterval(() => {
        current += increment;
        setOpacity(Math.min(current, 1.0));
        if (current >= 1.0) {
          clearInterval(fadeIn);
        }
      }, interval);
    }, 100);
  }, []);

  return (
    <Box className={classes.container} opacity={opacity}>
      {showCatalogue ? (
        <Catalogue slot={slot} close={close} />
      ) : (
        <Transition
          mounted={loaded}
          transition="fade-left"
          duration={250}
          exitDuration={250}
          timingFunction="ease"
        >
          {(styles) => (
            <Box className={classes.wrapper} style={styles}>
              <Stack p="md" gap="xs" className={classes.box}>
                {loading ? (
                  <Loading />
                ) : (
                  <>
                    <Flex direction="column" gap={0}>
                      <Text
                        className={classes.name}
                        c="cyan.3"
                        fz="2.35rem"
                        tt="uppercase"
                        ff="Teko, sans-serif"
                        fw={500}
                      >
                        {truncateText(stats.label)}
                      </Text>
                      <Group mt={-15}>
                        <Text c="gray.3" ff="Teko, sans-serif" fz="1.75rem">
                          {stats.category}
                        </Text>
                        <Text
                          c="gray.3"
                          ff="Teko, sans-serif"
                          fz="1.75rem"
                          ml="auto"
                        >
                          {stats.class}
                        </Text>
                      </Group>
                    </Flex>
                    <StatsBar info={stats["info"]} />
                    <Group grow w={"100%"} p="xs">
                      <Center c="gray.1">
                        <IconGauge size="1.05rem" />
                        <Text ml={5} tt={"uppercase"} fz="sm">
                          {`${stats?.speed} ${stats.unit}`}
                        </Text>
                      </Center>
                      <Center c="gray.1">
                        <IconUsers size="1.0rem" />
                        <Text
                          ml={5}
                          fz="sm"
                        >{`${stats?.seats} ${lang.passengers}`}</Text>
                      </Center>
                    </Group>
                    {stats.price && (
                      <Text
                        tt="uppercase"
                        c="cyan.1"
                        fz="1.35rem"
                        ff="Teko, sans-serif"
                        ta="center"
                      >{`Starting at $${stats.price.toLocaleString(
                        "en-US"
                      )}`}</Text>
                    )}
                  </>
                )}
              </Stack>
              <Group mt="xs">
                <Group gap="xs">
                  <Kbd pl="xs" pr="xs" className={classes.kbd} c="gray.1">
                    {lang.catalogue_key}
                  </Kbd>
                  <Text fw={600} c="gray.1" fz="sm">
                    {lang.catalogue}
                  </Text>
                </Group>
                {testDrive && (
                  <Group gap="xs">
                    <Kbd pl="xs" pr="xs" className={classes.kbd} c="gray.1">
                      {lang.test_key}
                    </Kbd>
                    <Text fw={600} c="gray.1" fz="sm">
                      {lang.test_drive}
                    </Text>
                  </Group>
                )}
              </Group>
            </Box>
          )}
        </Transition>
      )}
    </Box>
  );
};
