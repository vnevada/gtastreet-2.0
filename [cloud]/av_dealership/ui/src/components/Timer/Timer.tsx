import { Text, Box, Transition } from "@mantine/core";
import { Timer } from "../../hooks/Timer";
import { useRecoilValue } from "recoil";
import { Lang, TimerSeconds } from "../../recoil/atoms";
import classes from "./style.module.css";
import { useEffect, useState } from "react";

export const TimerPanel = () => {
  const lang: any = useRecoilValue(Lang);
  const seconds = useRecoilValue(TimerSeconds);
  const [loaded, setLoaded] = useState(false);
  useEffect(() => {
    setTimeout(() => {
      setLoaded(true);
    }, 250);
  }, []);
  return (
    <Transition
      mounted={loaded}
      transition="fade-right"
      duration={250}
      timingFunction="ease"
    >
      {(styles) => (
        <Box className={classes.container} style={styles}>
          <Box className={classes.box} p="lg" c="white" fw={600}>
            <Text
              className={classes.title}
              fz="1.4rem"
              c="cyan.3"
              fw={600}
              lh={1}
              lts={0.55}
            >
              {lang.time_remaining}
            </Text>
            <Box className={classes.divider} />
            <Timer deadline={seconds} expired={lang.ending} shortFormat />
          </Box>
        </Box>
      )}
    </Transition>
  );
};
