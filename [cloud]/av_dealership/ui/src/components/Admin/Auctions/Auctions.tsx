import {
  Group,
  Text,
  Button,
  ScrollArea,
  Flex,
  Image,
  Card,
  Grid,
} from "@mantine/core";
import { useEffect, useState } from "react";
import { fetchNui, isEnvBrowser } from "../../../hooks/useNuiEvents";
import { AuctionsApi } from "../../../api/auctions";
import { useViewportSize } from "@mantine/hooks";
import { Loading } from "../../Loading";
import { Timer } from "../../../hooks/Timer";
import { useRecoilState, useRecoilValue } from "recoil";
import { AllAuctions, Lang } from "../../../recoil/atoms";
import classes from "./style.module.css";
import global from "../../global.module.css";

const Auctions = () => {
  const lang: any = useRecoilValue(Lang);
  const [loaded, setLoaded] = useState(false);
  const [allAuctions, setAllAuctions] = useRecoilState(AllAuctions);
  const { height } = useViewportSize();

  const handleDelete = (identifier: string) => {
    setAllAuctions((prev) =>
      prev.filter((auction) => auction.identifier !== identifier)
    );
    fetchNui("av_dealership", "deleteAuction", identifier);
  };

  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui("av_dealership", "getAuctions");
      if (resp) {
        setAllAuctions(resp);
      } else {
        if (isEnvBrowser()) setAllAuctions(AuctionsApi);
      }
      setTimeout(() => {
        setLoaded(true);
      }, 200);
    };
    fetchData();
  }, []);
  if (!loaded) return <Loading />;
  return (
    <>
      <Group
        bg="#202124"
        p="sm"
        style={{
          borderRadius: "6px",
          border: "solid 1px rgba(255,255,255,0.1)",
        }}
      >
        <Text
          fz="lg"
          c="white"
          fw={500}
          lts={1}
        >{`${allAuctions.length} ${lang.auctions}`}</Text>
      </Group>
      <ScrollArea
        classNames={global}
        offsetScrollbars
        h={height > 900 ? `calc(90%)` : `calc(85%)`}
        type="hover"
        scrollbars="y"
        scrollbarSize={6}
        mt="md"
      >
        <Grid>
          {allAuctions.map((auction) => (
            <Grid.Col span={3} maw={265}>
              <Card className={classes.card} p="md" key={auction.identifier}>
                <Card.Section className={classes.imageSection}>
                  <Image
                    src={
                      auction.extraData.image
                        ? auction.extraData.image
                        : auction.extraData.photo
                        ? auction.extraData.photo
                        : `https://docs.fivem.net/vehicles/${auction.model}.webp`
                    }
                    h={75}
                    p={5}
                    fallbackSrc="./vehicle_default.png"
                    fit="scale-down"
                  />
                </Card.Section>
                <Grid mt="sm">
                  <Grid.Col span={6}>
                    <Flex direction="column">
                      <Text c="white" fz="sm" truncate>
                        {auction.label}
                      </Text>
                      <Text fz="xs" c="dimmed">
                        {lang.vehicle}
                      </Text>
                    </Flex>
                  </Grid.Col>
                  <Grid.Col span={6}>
                    <Flex direction="column">
                      <Text c="white" fz="sm">
                        <Timer
                          deadline={auction.seconds}
                          expired={lang.ending}
                        />
                      </Text>
                      <Text fz="xs" c="dimmed">
                        {lang.time_remaining}
                      </Text>
                    </Flex>
                  </Grid.Col>
                  <Grid.Col span={6}>
                    <Flex direction="column">
                      <Text c="white" fz="sm">
                        {`${
                          lang.money_symbol
                        }${auction.extraData.basePrice.toLocaleString(
                          "en-US"
                        )}`}
                      </Text>
                      <Text fz="xs" c="dimmed">
                        {lang.base_price}
                      </Text>
                    </Flex>
                  </Grid.Col>
                  <Grid.Col span={6}>
                    <Flex direction="column">
                      <Text c="white" fz="sm">
                        {`${
                          lang.money_symbol
                        }${auction.currentBid?.toLocaleString("en-US")}`}
                      </Text>
                      <Text fz="xs" c="dimmed">
                        {lang.current_bid}
                      </Text>
                    </Flex>
                  </Grid.Col>
                </Grid>
                <Button
                  mt="sm"
                  color="red"
                  size="xs"
                  onDoubleClick={() => {
                    handleDelete(auction.identifier);
                  }}
                >
                  {lang.buttons.delete_auction}
                </Button>
              </Card>
            </Grid.Col>
          ))}
        </Grid>
      </ScrollArea>
    </>
  );
};

export default Auctions;
