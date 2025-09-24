import {
  Modal,
  Text,
  Group,
  Table,
  Image,
  ActionIcon,
  Button,
  ScrollArea,
} from "@mantine/core";
import { IconX } from "@tabler/icons-react";
import { VehicleType } from "../../../../types/types";
import classes from "./style.module.css";
import global from "../../../global.module.css";
import { useEffect, useState } from "react";
import { Loading } from "../../../Loading";

interface Properties {
  list: VehicleType[];
  lang: any;
  setContract: (state: boolean) => void;
  removeVehicle: (index: number) => void;
  handleBuyContract: () => void;
}

function getTotalBasePrice(vehicles: VehicleType[]): number {
  return vehicles.reduce((total, vehicle) => total + vehicle.basePrice, 0);
}

export const Order = ({
  list,
  lang,
  setContract,
  removeVehicle,
  handleBuyContract,
}: Properties) => {
  const [loaded, setLoaded] = useState(false);
  const [rows, setRows] = useState<JSX.Element[]>([]);
  const total = getTotalBasePrice(list);
  useEffect(() => {
    const temp = list.map((vehicle, index) => (
      <Table.Tr key={`${vehicle.model}-${index}`}>
        <Table.Td>
          <Image
            src={
              vehicle.image
                ? vehicle.image
                : vehicle.photo
                ? vehicle.photo
                : `https://docs.fivem.net/vehicles/${vehicle.model}.webp`
            }
            alt={vehicle.model}
            h={30}
            p={5}
            fit="scale-down"
            fallbackSrc="./vehicle_default.png"
          />
        </Table.Td>
        <Table.Td>
          <Text fz="sm">{vehicle.label}</Text>
        </Table.Td>
        <Table.Td>
          <Text fz="sm">{`${
            lang.money_symbol
          }${vehicle.basePrice.toLocaleString("en-US")}`}</Text>
        </Table.Td>
        <Table.Td>
          <Group justify="center">
            <ActionIcon
              size="xs"
              variant="transparent"
              color="red"
              onClick={() => removeVehicle(index)}
            >
              <IconX />
            </ActionIcon>
          </Group>
        </Table.Td>
      </Table.Tr>
    ));

    setRows(temp);
    const timeout = setTimeout(() => setLoaded(true), 100);

    return () => clearTimeout(timeout);
  }, [list]);

  return (
    <Modal
      classNames={global}
      title={<Text c="white">{lang.order_details_title}</Text>}
      centered
      onClose={() => setContract(false)}
      opened
      size={600}
    >
      {loaded ? (
        <>
          <Group>
            <Text fz="sm">{`${lang.vehicles}:`}</Text>
            <Text fz="sm" c="gray.5">
              {list.length}
            </Text>
          </Group>
          <Group>
            <Text fz="sm">{`${lang.total_paid}:`}</Text>
            <Text fz="sm" c="gray.5">
              {`${lang.money_symbol}${total.toLocaleString("en-US")}`}
            </Text>
          </Group>

          <ScrollArea
            classNames={global}
            offsetScrollbars
            h={300}
            type="hover"
            scrollbars="y"
            scrollbarSize={6}
            mt="md"
          >
            <Table
              classNames={classes}
              horizontalSpacing="md"
              verticalSpacing="xs"
              highlightOnHover
              striped
              layout="fixed"
            >
              <Table.Thead>
                <Table.Tr>
                  <Table.Th />
                  <Table.Th>{lang.vehicle}</Table.Th>
                  <Table.Th>{lang.price}</Table.Th>
                  <Table.Th />
                </Table.Tr>
              </Table.Thead>
              <Table.Tbody>{rows}</Table.Tbody>
            </Table>
          </ScrollArea>

          <Button
            mt="md"
            fullWidth
            color="teal"
            disabled={list.length === 0}
            onClick={handleBuyContract}
          >
            {lang.buttons.complete_order}
          </Button>
        </>
      ) : (
        <Loading />
      )}
    </Modal>
  );
};
