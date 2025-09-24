import "@mantine/charts/styles.css";
import { Text, Box } from "@mantine/core";
import { AreaChart } from "@mantine/charts";
import { useRecoilValue } from "recoil";
import { DealerInfo, Lang } from "../../../../../recoil/atoms";
import classes from "./style.module.css";

export const Chart = () => {
  const { charts } = useRecoilValue(DealerInfo);
  const lang: any = useRecoilValue(Lang);
  return (
    <Box className={classes.card} p="xs">
      <Text fz="lg" c="gray.3" pl="24px">
        {lang.charts.title}
      </Text>
      <AreaChart
        mt="lg"
        h={350}
        data={charts}
        dataKey="date"
        series={[
          { name: "sells", label: lang.charts.sells, color: "green.3" },
          { name: "rentals", label: lang.charts.rentals, color: "pink.3" },
          { name: "auctions", label: lang.charts.auctions, color: "cyan.3" },
          { name: "imports", label: lang.charts.imports, color: "orange.3" },
          { name: "buys", label: lang.charts.buys, color: "teal.3" },
        ]}
        curveType="linear"
        tickLine="none"
        gridAxis="x"
        pr="lg"
      />
    </Box>
  );
};
