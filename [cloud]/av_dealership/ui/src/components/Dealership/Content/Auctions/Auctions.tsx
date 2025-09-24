import { useEffect, useState } from "react";
import {
  Text,
  Group,
  Grid,
  Select,
  TextInput,
  ScrollArea,
} from "@mantine/core";
import { IconSearch } from "@tabler/icons-react";
import { fetchNui } from "../../../../hooks/useNuiEvents";
import { FeaturesCard } from "./Card";
import { useRecoilValue, useRecoilState } from "recoil";
import {
  AllAuctions,
  allCategories,
  DealerInfo,
  Lang,
} from "../../../../recoil/atoms";
import { AuctionCard, ModalType } from "../../../../types/types";
import { Loading } from "../../../Loading";
import { useViewportSize } from "@mantine/hooks";
import { ModalMenu } from "../../ModalMenu/ModalMenu";
import otherClasses from "../../../global.module.css";

const Auctions = () => {
  const lang: any = useRecoilValue(Lang);
  const { height } = useViewportSize();
  const { name, funds } = useRecoilValue(DealerInfo);
  const [loaded, setLoaded] = useState(false);
  const [allAuctions, setAllAuctions] = useRecoilState(AllAuctions);
  const categories = useRecoilValue(allCategories);
  const [filtered, setFiltered] = useState(allAuctions);
  const [modal, setModal] = useState<ModalType>({
    state: false,
    info: {
      title: "",
      options: [],
    },
  });
  const handleBid = (data: AuctionCard) => {
    setModal({
      state: true,
      info: {
        title: lang.buttons.place_bid,
        options: [
          {
            type: "number",
            name: "bid",
            title: lang.dealer_funds,
            default: funds,
            min: data.currentBid,
            disabled: true,
            isMoney: true,
          },
          {
            title: lang.amount,
            type: "number",
            name: "bid",
            default: data.currentBid,
            min: data.currentBid,
            decimal: false,
            negative: false,
            zero: false,
            isMoney: true,
          },
        ],
        extraData: { event: "setBid", name, identifier: data.identifier },
        button: lang.buttons.confirm,
      },
    });
  };

  const handleSearch = (input: string) => {
    const search = input.toLowerCase();
    const res = allAuctions.filter(
      (item) =>
        (item.label ? item.label.toLowerCase().includes(search) : false) ||
        (item.model ? item.model.toLowerCase().includes(search) : false)
    );
    setFiltered(res);
  };

  const handleCategory = (input: string | null) => {
    if (!input) {
      setFiltered(allAuctions);
      return;
    }
    const search = input.toLowerCase();
    const res = allAuctions.filter((item) =>
      item.category ? item.category.toLowerCase().includes(search) : false
    );
    setFiltered(res);
  };
  const modalCallback = (data?: any) => {
    setModal({ ...modal, state: false });
    if (data?.bid) {
      fetchNui("av_dealership", data.extraData.event, data);
    }
  };
  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui("av_dealership", "getAuctions");
      if (resp) {
        setAllAuctions(resp);
        setFiltered(resp);
      }
      setTimeout(() => {
        setLoaded(true);
      }, 200);
    };
    if (!loaded) {
      fetchData();
    }
    setFiltered(allAuctions);
  }, [allAuctions]);
  if (!loaded) return <Loading />;
  return (
    <>
      {modal.state && <ModalMenu data={modal} callback={modalCallback} />}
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
        >{`${filtered.length} ${lang.auctions}`}</Text>
        <Group ml="auto">
          <TextInput
            classNames={{ input: otherClasses.input }}
            placeholder={lang.search}
            leftSection={<IconSearch style={{ width: "14px" }} />}
            size="xs"
            onChange={(e) => {
              handleSearch(e.target.value);
            }}
          />
          <Select
            classNames={{
              input: otherClasses.input,
              dropdown: otherClasses.dropdown,
              option: otherClasses.option,
            }}
            data={categories}
            placeholder={lang.category}
            size="xs"
            onChange={(e) => {
              handleCategory(e);
            }}
            allowDeselect
          />
        </Group>
      </Group>
      <ScrollArea
        classNames={otherClasses}
        offsetScrollbars
        h={height > 900 ? `calc(90%)` : `calc(85%)`}
        type="hover"
        scrollbars="y"
        scrollbarSize={6}
        mt="md"
      >
        <Grid>
          {filtered.map((auction, index) => (
            <Grid.Col key={index} span={3} maw={265}>
              <FeaturesCard
                data={auction}
                lang={lang}
                isAdmin={false}
                handleBid={handleBid}
                dealership={name}
              />
            </Grid.Col>
          ))}
        </Grid>
      </ScrollArea>
    </>
  );
};

export default Auctions;
