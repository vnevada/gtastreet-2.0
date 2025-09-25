import { Stack, Tooltip, ActionIcon } from "@mantine/core";
import {
  IconBuildingWarehouse,
  IconGavel,
  IconListCheck,
  IconBuildingSkyscraper,
} from "@tabler/icons-react";
import classes from "./style.module.css";
import { useRecoilValue } from "recoil";
import { Lang } from "../../../recoil/atoms";

const iconStyle = {
  height: "16px",
  width: "16px",
};

interface Properties {
  tab: string;
  setTab: (option: string) => void;
}

export const Navbar = ({ tab, setTab }: Properties) => {
  const lang: any = useRecoilValue(Lang);
  const tabs = [
    {
      icon: IconBuildingSkyscraper,
      tab: "dealerships",
      label: lang.navbar.dealerships,
    },
    {
      icon: IconGavel,
      tab: "auctions",
      label: lang.navbar.auctions,
    },
    {
      icon: IconBuildingWarehouse,
      tab: "warehouse",
      label: lang.navbar.warehouse,
    },
    {
      icon: IconListCheck,
      tab: "vehicles",
      label: lang.navbar.import_vehicles,
    },
  ];
  return (
    <Stack className={classes.list} p="md" bg="#202124">
      {tabs.map((option, index) => (
        <Tooltip
          key={index}
          label={option.label}
          color="dark.5"
          fz="xs"
          position="right-end"
          onClick={() => {
            setTab(option.tab);
          }}
        >
          <ActionIcon
            size="sm"
            variant="transparent"
            color={tab == option.tab ? "cyan.3" : "gray"}
          >
            <option.icon style={iconStyle} />
          </ActionIcon>
        </Tooltip>
      ))}
    </Stack>
  );
};
