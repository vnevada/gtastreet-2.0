import { Text, Grid, Card, Group } from "@mantine/core";
import {
  IconBellDollar,
  IconBuildingBank,
  IconKey,
  IconBox,
} from "@tabler/icons-react";
import classes from "./style.module.css";
import { useViewportSize } from "@mantine/hooks";
import { useRecoilValue } from "recoil";
import { DealerInfo, Lang } from "../../../../../recoil/atoms";

export const HeaderStats = () => {
  const lang: any = useRecoilValue(Lang);
  const { permissions, todayEarnings, stock, funds, rentals }: any =
    useRecoilValue(DealerInfo);
  const iconStyle = { height: "16px", width: "16px" };
  const cards = [
    {
      field: "todaySales",
      label: lang.todayEarnings,
      color: "#faa2c1",
      value: todayEarnings,
      money: true,
      icon: IconBellDollar,
      permission: "bank",
    },
    {
      field: "funds",
      label: lang.available_funds,
      color: "#63e6be",
      value: funds,
      money: true,
      icon: IconBuildingBank,
      permission: "bank",
    },
    {
      field: "rentals",
      label: lang.active_rentals,
      color: "#ffe066",
      value: rentals,
      icon: IconKey,
    },
    {
      field: "stock",
      label: lang.vehicles_in_stock,
      color: "#4dabf7",
      value: stock,
      icon: IconBox,
    },
  ];
  const { width } = useViewportSize();
  return (
    <Grid>
      {cards
        .filter((option: any) => {
          if (!option.permission) return true;
          if (permissions.isBoss) return true;
          return permissions[option.permission] === true;
        })
        .map((data, key) => (
          <Grid.Col key={key} span={3}>
            <Card className={classes.card} p="md">
              <Text fz="22px" c="white" fw={600} lh={1.15}>
                {data.money
                  ? `$${(data.value ?? 0).toLocaleString("en-US")}`
                  : `${(data.value ?? 0).toLocaleString("en-US")}`}
              </Text>
              <Group mt="xs" gap="xs">
                {width > 1080 && (
                  <data.icon style={iconStyle} color={data.color} />
                )}
                <Text fz="sm" c="dimmed" fw={500}>
                  {data.label}
                </Text>
              </Group>
            </Card>
          </Grid.Col>
        ))}
    </Grid>
  );
};
