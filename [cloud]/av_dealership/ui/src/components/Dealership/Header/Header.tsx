import { Group, Text, ActionIcon } from "@mantine/core";
import { useRecoilState, useRecoilValue } from "recoil";
import { IconPower } from "@tabler/icons-react";
import { DealerInfo, Lang } from "../../../recoil/atoms";
import classes from "./style.module.css";
import { fetchNui } from "../../../hooks/useNuiEvents";

export const Header = () => {
  const lang: any = useRecoilValue(Lang);
  const [info, setInfo] = useRecoilState(DealerInfo);
  const handleToggle = () => {
    setInfo({ ...info, open: !info.open });
    fetchNui("av_dealership", "handleBlip", {
      state: !info.open,
      name: info.name,
    });
  };
  return (
    <Group className={classes.header} p="sm" h={46} bg="#202124">
      <Text fz="md" fw={600} c="white" ml={6}>
        {info.label}
      </Text>
      <Group ml="auto" gap="xs">
        <Text fz="xs" c="white">
          {info.open ? lang.open : lang.closed}
        </Text>
        <ActionIcon
          size="sm"
          variant="transparent"
          color={info.open ? "teal.3" : "red.4"}
          onClick={() => {
            handleToggle();
          }}
        >
          <IconPower />
        </ActionIcon>
      </Group>
    </Group>
  );
};
