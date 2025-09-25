import {
  Group,
  Text,
  TextInput,
  Select,
  Button,
  ScrollArea,
  Grid,
} from "@mantine/core";
import { useEffect, useState } from "react";
import { useRecoilValue } from "recoil";
import { IconSearch } from "@tabler/icons-react";
import { allCategories, DealerInfo, Lang } from "../../../../recoil/atoms";
import {
  ModalType,
  SellContractType,
  VehicleType,
} from "../../../../types/types";
import global from "../../../global.module.css";
import {
  fetchNui,
  isEnvBrowser,
  useNuiEvent,
} from "../../../../hooks/useNuiEvents";
import { Loading } from "../../../Loading";
import { emptyVehicle } from "../../../../api/vehicle";
import { useViewportSize } from "@mantine/hooks";
import { ApiWarehouse } from "../../../../api/warehouse";
import { FeaturesCard } from "./Card";
import { ModalMenu } from "../../ModalMenu/ModalMenu";
import { SellCard } from "../Warehouse/SellCard";
import { RentCard } from "../Warehouse/RentCard";

const Preowned = () => {
  const lang: any = useRecoilValue(Lang);
  const { name, permissions }: any = useRecoilValue(DealerInfo);
  const categories = useRecoilValue(allCategories);
  const [loaded, setLoaded] = useState(false);
  const [allVehicles, setAllVehicles] = useState<VehicleType[]>([]);
  const [filtered, setFiltered] = useState<VehicleType[]>([]);
  const [showSell, setShowSell] = useState(false);
  const [showRent, setShowRent] = useState(false);
  const [rentData, setRentData] = useState({
    maxDays: 15,
    percentage: 5,
  });
  const [currentVehicle, setCurrentVehicle] =
    useState<VehicleType>(emptyVehicle);
  const { height } = useViewportSize();
  const [modal, setModal] = useState<ModalType>({
    state: false,
    info: {
      title: "",
      options: [],
    },
  });

  const handleSearch = (input: string) => {
    const search = input.toLowerCase();
    const res = allVehicles.filter(
      (item) =>
        (item.label ? item.label.toLowerCase().includes(search) : false) ||
        (item.model ? item.model.toLowerCase().includes(search) : false)
    );
    setFiltered(res);
  };

  const handleCategory = (input: string | null) => {
    if (!input) {
      setFiltered(allVehicles);
      return;
    }
    const search = input.toLowerCase();
    const res = allVehicles.filter((item) =>
      item.category ? item.category.toLowerCase().includes(search) : false
    );
    setFiltered(res);
  };
  const handleTest = (vehicle: VehicleType) => {
    setModal({
      ...modal,
      state: true,
      info: {
        title: vehicle.label,
        options: [
          {
            type: "info",
            description: lang.test_drive_confirmation,
            size: "sm",
          },
        ],
        extraData: {
          event: "spawnTest",
          model: vehicle.model,
          name,
          plate: vehicle.plate,
          isPreowned: true,
        },
        button: lang.buttons.confirm,
      },
    });
  };
  const modalCallback = (data?: any) => {
    setModal({ ...modal, state: false });
    if (data) fetchNui("av_dealership", data.extraData.event, data);
  };
  const handleSell = async (vehicle: VehicleType) => {
    setCurrentVehicle(vehicle);
    setShowSell(true);
  };
  const handleRent = async (vehicle: VehicleType) => {
    setCurrentVehicle(vehicle);
    setShowRent(true);
  };

  const handleBill = (contract: SellContractType) => {
    setShowSell(false);
    fetchNui("av_dealership", "sellVehicle", {
      name,
      contract,
    });
  };

  useNuiEvent("removePreowned", (plates: string) => {
    const updated = allVehicles.filter(
      (vehicle: any) => vehicle.plate !== plates
    );
    setAllVehicles(updated);
    setFiltered(updated);
  });
  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui("av_dealership", "getPreowned", name);
      if (resp) {
        setAllVehicles(resp.vehicles);
        setFiltered(resp.vehicles);
        setRentData(resp.rent);
      } else {
        if (isEnvBrowser()) {
          setAllVehicles(ApiWarehouse);
          setFiltered(ApiWarehouse);
        }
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
      {modal.state && <ModalMenu data={modal} callback={modalCallback} />}
      {showSell && (
        <SellCard
          vehicle={currentVehicle}
          showModal={setShowSell}
          handleBill={handleBill}
          isPreowned={true}
        />
      )}
      {showRent && (
        <RentCard
          vehicle={currentVehicle}
          showModal={setShowRent}
          conditions={rentData}
          isPreowned={true}
        />
      )}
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
        >{`${filtered.length} ${lang.vehicles}`}</Text>
        <Group ml="auto">
          <TextInput
            classNames={{ input: global.input }}
            placeholder={lang.search}
            leftSection={<IconSearch style={{ width: "14px" }} />}
            size="xs"
            onChange={(e) => {
              handleSearch(e.target.value);
            }}
          />
          <Select
            placeholder={lang.category}
            classNames={{
              input: global.input,
              dropdown: global.dropdown,
              option: global.option,
            }}
            size="xs"
            data={categories}
            onChange={(e) => {
              handleCategory(e);
            }}
          />
          {permissions.isBoss | permissions.buy && (
            <Button
              color="teal"
              size="xs"
              onClick={() => {
                fetchNui("av_dealership", "giveContract", name);
              }}
            >
              {lang.buttons.print_contract}
            </Button>
          )}
        </Group>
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
          {filtered.slice(0, 150).map((vehicle) => (
            <Grid.Col span={3} maw={265}>
              <FeaturesCard
                data={vehicle}
                lang={lang}
                testVehicle={handleTest}
                sellVehicle={handleSell}
                rentVehicle={handleRent}
                permissions={permissions}
              />
            </Grid.Col>
          ))}
        </Grid>
      </ScrollArea>
    </>
  );
};

export default Preowned;
