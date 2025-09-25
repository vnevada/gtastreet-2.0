import { Stack, Tooltip, ActionIcon } from "@mantine/core";
import {
  IconLayoutGrid,
  IconGavel,
  IconUsers,
  IconBox,
  IconReceiptDollar,
  IconSettings,
  IconBuildingBank,
  IconCalendarTime,
  IconColorFilter,
  IconBuildingWarehouse,
  IconRotateClockwise,
} from "@tabler/icons-react";
import classes from "./style.module.css";
import { useRecoilValue } from "recoil";
import { DealerInfo, Lang } from "../../../recoil/atoms";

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
  const { permissions, preowned }: any = useRecoilValue(DealerInfo);
  const tabs = [
    {
      icon: IconLayoutGrid,
      tab: "overview",
      label: lang.navbar.overview,
      permission: false,
    },
    {
      icon: IconGavel,
      tab: "auctions",
      label: lang.navbar.auctions,
      permission: "auctions",
    },
    {
      icon: IconBuildingBank,
      tab: "bank",
      label: lang.navbar.bank,
      permission: "bank",
    },
    {
      icon: IconUsers,
      tab: "employees",
      label: lang.navbar.employees,
      permission: "employees",
    },
    {
      icon: IconBox,
      tab: "orders",
      label: lang.navbar.orders,
      permission: "orders",
    },
    {
      icon: IconReceiptDollar,
      tab: "financing",
      label: lang.navbar.financing,
      permission: "financing",
    },
    {
      icon: IconCalendarTime,
      tab: "rentals",
      label: lang.navbar.rentals,
      permission: "rentals",
    },
    {
      icon: IconColorFilter,
      tab: "showroom",
      label: lang.navbar.showroom,
      permission: "showroom",
    },
    {
      icon: IconBuildingWarehouse,
      tab: "warehouse",
      label: lang.navbar.warehouse,
      permission: "warehouse",
    },
    ...(preowned
      ? [
          {
            icon: IconRotateClockwise,
            tab: "preowned",
            label: lang.navbar.preowned,
            permission: "warehouse",
          },
        ]
      : []),
    {
      icon: IconSettings,
      tab: "settings",
      label: lang.navbar.settings,
      permission: "isBoss",
    },
  ];
  return (
    <Stack className={classes.list} p="md" bg="#202124">
      {tabs
        .filter((option: any) => {
          if (!option.permission) return true;
          if (permissions.isBoss) return true;
          return permissions[option.permission] === true;
        })
        .map((option, index) => (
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
              color={tab === option.tab ? "cyan.3" : "gray"}
            >
              <option.icon style={iconStyle} />
            </ActionIcon>
          </Tooltip>
        ))}
    </Stack>
  );
};
