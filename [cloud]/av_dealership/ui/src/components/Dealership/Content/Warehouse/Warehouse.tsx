import {
  Group,
  Text,
  Select,
  TextInput,
  ScrollArea,
  Grid,
  Button,
} from "@mantine/core";
import { useEffect, useState } from "react";
import {
  fetchNui,
  isEnvBrowser,
  useNuiEvent,
} from "../../../../hooks/useNuiEvents";
import { useRecoilValue } from "recoil";
import { allCategories, DealerInfo, Lang } from "../../../../recoil/atoms";
import { ApiWarehouse } from "../../../../api/warehouse";
import {
  ModalType,
  SellContractType,
  VehicleType,
} from "../../../../types/types";
import { IconSearch } from "@tabler/icons-react";
import { useViewportSize } from "@mantine/hooks";
import { FeaturesCard } from "./Card";
import { Loading } from "../../../Loading";
import { ModalMenu } from "../../ModalMenu/ModalMenu";
import { Order } from "./Order";
import { SellCard } from "./SellCard";
import { emptyVehicle } from "../../../../api/vehicle";
import global from "../../../global.module.css";
import { RentCard } from "./RentCard";

const Warehouse = () => {
  const lang: any = useRecoilValue(Lang);
  const { name, permissions } = useRecoilValue(DealerInfo);
  const categories = useRecoilValue(allCategories);
  const [loaded, setLoaded] = useState(false);
  const [allVehicles, setAllVehicles] = useState<VehicleType[]>([]);
  const [filtered, setFiltered] = useState<VehicleType[]>([]);
  const [showContract, setShowContract] = useState(false);
  const [showRent, setShowRent] = useState(false);
  const [contractList, setContractList] = useState<VehicleType[]>([]);
  const [showSell, setShowSell] = useState(false);
  const [driveTestOpen, setDriveTestOpen] = useState(false);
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
  const [maxVehicles, setMaxVehicles] = useState(10);

  useNuiEvent("removeStock", (model: string) => {
    const updated = allVehicles.map((vehicle) =>
      vehicle.model === model
        ? { ...vehicle, stock: Math.max(vehicle.stock - 1, 0) }
        : vehicle
    );
    setAllVehicles(updated);
    setFiltered(updated);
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

  const handleContract = (vehicle: VehicleType) => {
    const length = contractList.length;
    if (length == maxVehicles) {
      fetchNui("av_dealership", "showMessage", {
        message: lang.order_max,
        type: "error",
      });
      return;
    }
    setContractList([...contractList, vehicle]);
  };
  const handleBuyContract = async () => {
    setShowContract(false);
    setLoaded(false);
    const resp = await fetchNui("av_dealership", "buyContract", {
      contract: contractList,
      name,
    });
    if (resp) {
      setContractList([]);
    }
    setLoaded(true);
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
        extraData: { event: "spawnTest", model: vehicle.model, name },
        button: lang.buttons.confirm,
      },
    });
  };

  const handleRemoveVehicle = (toRemove: number) => {
    setContractList((prev) => prev.filter((_, index) => index !== toRemove));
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
  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui("av_dealership", "getWarehouse", name);
      if (resp) {
        setMaxVehicles(Number(resp.maxOrder));
        setRentData(resp.rent);
        setDriveTestOpen(resp.testDrive);
        const filteredVehicles = Object.values(resp.allVehicles)
          .filter((vehicle: any) => vehicle.dealerships.includes(name))
          .map((vehicle: any) => ({ ...vehicle }));
        const updatedVehicles = filteredVehicles
          .map((vehicle: any) => {
            const matchingData = resp.vehicles.find(
              (data: any) => data.model === vehicle.model
            );
            if (matchingData && matchingData.stock !== undefined) {
              vehicle = { ...vehicle, stock: matchingData.stock };
            } else {
              vehicle = { ...vehicle, stock: 0 };
            }
            return vehicle;
          })
          .sort((a: any, b: any) => b.stock - a.stock);
        const updatedAllVehicles: any = { ...resp.allVehicles };
        updatedVehicles.forEach((vehicle: any) => {
          updatedAllVehicles[vehicle.model] = { ...vehicle };
        });
        setAllVehicles(updatedVehicles);
        setFiltered(updatedVehicles);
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
        />
      )}
      {showRent && (
        <RentCard
          vehicle={currentVehicle}
          showModal={setShowRent}
          conditions={rentData}
        />
      )}
      {showContract && (
        <Order
          list={contractList}
          lang={lang}
          setContract={setShowContract}
          removeVehicle={handleRemoveVehicle}
          handleBuyContract={handleBuyContract}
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
          <Button
            color="teal"
            size="xs"
            onClick={() => {
              setShowContract(true);
            }}
          >
            {contractList.length > 0
              ? `(${contractList.length}) ${lang.buttons.order_details}`
              : lang.buttons.order_details}
          </Button>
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
                driveTestOpen={driveTestOpen}
                addVehicle={handleContract}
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

export default Warehouse;
