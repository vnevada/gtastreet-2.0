import {
  Group,
  Text,
  Button,
  TextInput,
  ScrollArea,
  ActionIcon,
  Tooltip,
  Select,
} from "@mantine/core";
import { useEffect, useState } from "react";
import { TableData } from "./TableData";
import { fetchNui, isEnvBrowser } from "../../../hooks/useNuiEvents";
import { ApiWarehouse } from "../../../api/warehouse";
import { ModalType, SelectType, VehicleType } from "../../../types/types";
import { Loading } from "../../Loading";
import { useViewportSize } from "@mantine/hooks";
import { useRecoilState, useRecoilValue } from "recoil";
import { AllVehicles, Lang } from "../../../recoil/atoms";
import { ModalCard } from "./ModalCard";
import { ApiCategories } from "../../../api/api";
import { ApiDealershipsList } from "../../../api/dealerships";
import { IconRefresh } from "@tabler/icons-react";
import { ModalMenu } from "../../Dealership/ModalMenu/ModalMenu";
import global from "../../global.module.css";

const Warehouse = () => {
  const lang: any = useRecoilValue(Lang);
  const [loaded, setLoaded] = useState(false);
  const [allCategories, setAllCategories] = useState<SelectType[]>([]);
  const [allDealerships, setAllDealerships] = useState<SelectType[]>([]);
  const [vehicles, setVehicles] = useRecoilState(AllVehicles);
  const [filtered, setFiltered] = useState<VehicleType[]>([]);
  const [selected, setSelected] = useState<VehicleType[] | string[]>([]);
  const [showAuction, setShowAuction] = useState(false);
  const [modal, setModal] = useState<ModalType>({
    state: false,
    info: {
      title: "",
      options: [],
    },
  });
  const { height } = useViewportSize();
  const handleAuction = (vehice: VehicleType) => {
    setModal({
      state: false,
      info: {
        title: lang.new_auction,
        options: [
          {
            name: "basePrice",
            title: lang.base_price,
            default: vehice.basePrice,
            disabled: true,
            type: "number",
          },
          {
            name: "price",
            title: lang.starting_bid,
            type: "number",
            asterisk: true,
          },
          {
            name: "time",
            title: lang.ends_in,
            type: "number",
            asterisk: true,
          },
        ],
        extraData: {
          event: "createAuction",
          model: vehice.model,
        },
        button: lang.buttons.confirm,
      },
    });
    setShowAuction(true);
  };
  const handleCategory = (value: string | null) => {
    if (!value) {
      setFiltered(vehicles);
      return;
    }
    const res = vehicles.filter((item) =>
      item.category ? item.category.toLowerCase().includes(value) : false
    );
    setFiltered(res);
  };
  const refreshVehicles = async () => {
    setLoaded(false);
    const resp = await fetchNui("av_dealership", "getAllVehicles");
    if (resp) {
      setVehicles(resp);
      setFiltered(resp);
    }
    setTimeout(() => {
      setLoaded(true);
    }, 200);
  };
  const handleSearch = (input: string) => {
    const search = input.toLowerCase();
    const res = vehicles.filter(
      (item) =>
        (item.label ? item.label.toLowerCase().includes(search) : false) ||
        (item.model ? item.model.toLowerCase().includes(search) : false)
    );
    setFiltered(res);
  };
  const fetchData = async () => {
    const resp = await fetchNui("av_dealership", "adminWarehouse");
    if (resp) {
      setFiltered(vehicles);
      setAllCategories(resp.categories);
      setAllDealerships(resp.dealerships);
    } else {
      if (isEnvBrowser()) {
        setVehicles(ApiWarehouse);
        setFiltered(ApiWarehouse);
        setAllCategories(ApiCategories);
        setAllDealerships(ApiDealershipsList);
      }
    }
  };

  const handleEdit = (vehicle: VehicleType) => {
    setModal({
      state: true,
      info: {
        title: vehicle.label,
        options: [
          {
            type: "text",
          },
        ],
        extraData: {
          event: "editVehicle",
          vehicle,
          vehicles: [vehicle.model],
        },
        button: lang.buttons.confirm,
      },
    });
  };
  const handleDelete = (model: string) => {
    const res = vehicles.filter((vehicle) => vehicle.model !== model);
    const res2 = filtered.filter((vehicle) => vehicle.model !== model);
    setVehicles(res);
    setFiltered(res2);
    fetchNui("av_dealership", "deleteVehicle", [model]);
  };

  const handleEditBulk = () => {
    setModal({
      state: true,
      info: {
        title: lang.edit_vehicles,
        options: [],
        extraData: {
          event: "editVehicle",
          vehicles: selected,
        },
        button: lang.buttons.confirm,
      },
    });
  };
  const handleDeleteBulk = () => {
    const modelsToDelete =
      typeof selected[0] === "object"
        ? (selected as VehicleType[]).map((v) => v.model)
        : (selected as string[]);

    const updated = vehicles.filter(
      (vehicle) => !modelsToDelete.includes(vehicle.model)
    );
    setFiltered(updated);
    setVehicles(updated);
    setSelected([]);
    fetchNui("av_dealership", "deleteVehicle", modelsToDelete);
  };
  const modalCallback = async (data: any) => {
    setShowAuction(false);
    if (!data) {
      setModal({ ...modal, state: false });
      return;
    }
    setModal({ ...modal, state: false });
    setLoaded(false);
    const event = data.event ?? data.extraData.event;
    const resp = await fetchNui("av_dealership", event, data);
    setLoaded(true);
    if (!resp) return;
    setVehicles(resp);
    setFiltered(resp);
  };
  useEffect(() => {
    fetchData();
    setTimeout(() => {
      setLoaded(true);
    }, 200);
  }, []);
  if (!loaded) return <Loading />;
  return (
    <>
      {showAuction && <ModalMenu data={modal} callback={modalCallback} />}
      {modal.state && (
        <ModalCard
          data={modal}
          callback={modalCallback}
          categories={allCategories}
          dealerships={allDealerships}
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
        <Group>
          <Text
            fz="lg"
            c="white"
            fw={500}
            lts={1}
          >{`${filtered.length} ${lang.vehicles}`}</Text>
          <Select
            classNames={global}
            size="xs"
            data={allCategories}
            searchable
            allowDeselect
            placeholder={lang.categories}
            onChange={handleCategory}
          />
        </Group>
        <Group ml="auto">
          <Tooltip label={lang.buttons.refresh} color="dark.5">
            <ActionIcon
              variant="transparent"
              color="teal"
              onClick={refreshVehicles}
              size="xs"
            >
              <IconRefresh />
            </ActionIcon>
          </Tooltip>
          <Button
            size="xs"
            disabled={selected.length == 0}
            onClick={() => {
              handleEditBulk();
            }}
          >
            {lang.buttons.edit_selected}
          </Button>
          <Button
            size="xs"
            color="red"
            disabled={selected.length == 0}
            onDoubleClick={() => {
              handleDeleteBulk();
            }}
          >
            {lang.buttons.delete_selected}
          </Button>
          <TextInput
            classNames={global}
            placeholder={lang.search}
            size="xs"
            onChange={(e) => {
              handleSearch(e.target.value);
            }}
          />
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
        <TableData
          vehicles={filtered}
          setSelected={setSelected}
          handleEdit={handleEdit}
          handleDelete={handleDelete}
          handleAuction={handleAuction}
        />
      </ScrollArea>
    </>
  );
};

export default Warehouse;
