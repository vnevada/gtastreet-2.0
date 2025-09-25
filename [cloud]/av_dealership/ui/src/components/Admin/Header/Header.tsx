import { ActionIcon, Group, Text, Tooltip } from "@mantine/core";
import { IconHelp } from "@tabler/icons-react";
import { useRecoilValue } from "recoil";
import { Lang } from "../../../recoil/atoms";
import classes from "./style.module.css";
import { openURL } from "../../../hooks/openURL";

export const Header = () => {
  const lang: any = useRecoilValue(Lang);
  return (
    <Group className={classes.header} p="sm" h={46} bg="#202124">
      <Text fz="md" fw={600} c="white" ml={6}>
        {lang.admin_header}
      </Text>
      <Tooltip label={lang.docs_tooltip} fz="sm" color="dark.5">
        <ActionIcon
          ml="auto"
          variant="transparent"
          color="gray.5"
          size="sm"
          onClick={() => {
            openURL(
              "https://docs.av-scripts.com/guides/dealerships/admin-panel"
            );
          }}
        >
          <IconHelp />
        </ActionIcon>
      </Tooltip>
    </Group>
  );
};
