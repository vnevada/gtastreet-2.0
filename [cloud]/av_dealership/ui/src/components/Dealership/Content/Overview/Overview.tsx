import { Grid } from "@mantine/core";
import { HeaderStats } from "./HeaderStats/HeaderStats";
import { useEffect, useState } from "react";
import { Loading } from "../../../Loading";
import { Chart } from "./Chart/Chart";
import { Tops } from "./Tops/Tops";

const Overview = () => {
  const [loaded, setLoaded] = useState(false);
  useEffect(() => {
    const fetchData = async () => {
      setTimeout(() => {
        setLoaded(true);
      }, 200);
    };
    fetchData();
  }, []);
  if (!loaded) return <Loading />;
  return (
    <>
      <HeaderStats />
      <Grid mt="xs">
        <Grid.Col span={9}>
          <Chart />
        </Grid.Col>
        <Grid.Col span={3}>
          <Tops />
        </Grid.Col>
      </Grid>
    </>
  );
};

export default Overview;
