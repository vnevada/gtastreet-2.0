import { useState } from "react";
import {
  Table,
  Checkbox,
  Flex,
  Text,
  Image,
  Group,
  ActionIcon,
  Tooltip,
} from "@mantine/core";
import { IconEdit, IconTrash, IconGavel } from "@tabler/icons-react";
import classes from "./style.module.css";
import { VehicleType } from "../../../types/types";
import { useRecoilValue } from "recoil";
import { Lang } from "../../../recoil/atoms";

interface Properties {
  vehicles: VehicleType[];
  setSelected: (selection: VehicleType[] | string[]) => void;
  handleEdit: (vehicle: VehicleType) => void;
  handleDelete: (model: string) => void;
  handleAuction: (vehicle: VehicleType) => void;
}

export const TableData = ({
  vehicles,
  setSelected,
  handleEdit,
  handleDelete,
  handleAuction,
}: Properties) => {
  const lang: any = useRecoilValue(Lang);
  const [selectedRows, setSelectedRows] = useState<string[]>([]);
  const toggleAll = () => {
    const updated =
      vehicles.length === selectedRows.length
        ? []
        : vehicles.map((item) => item.model);
    setSelectedRows(updated);

    setSelected(updated);
  };
  const handleSelected = (checked: boolean, model: string) => {
    const updated = checked
      ? [...selectedRows, model]
      : selectedRows.filter((m) => m !== model);
    setSelectedRows(updated);
    setSelected(updated);
  };
  const rows = vehicles.slice(0, 200).map((vehicle) => (
    <Table.Tr
      key={vehicle.model}
      bg={
        selectedRows.includes(vehicle.model)
          ? "var(--mantine-color-blue-light)"
          : undefined
      }
    >
      <Table.Td>
        <Checkbox
          size="xs"
          aria-label={lang.select_row}
          checked={selectedRows.includes(vehicle.model)}
          onChange={(event) => {
            handleSelected(event.currentTarget.checked, vehicle.model);
          }}
        />
      </Table.Td>
      <Table.Td>
        <Image
          src={
            vehicle.image
              ? vehicle.image
              : vehicle.photo
              ? vehicle.photo
              : `https://docs.fivem.net/vehicles/${vehicle.model}.webp`
          }
          h={30}
          fallbackSrc="./vehicle_default.png"
          fit="scale-down"
        />
      </Table.Td>
      <Table.Td>
        <Flex direction="column">
          <Text fz="sm" truncate>
            {vehicle.label}
          </Text>
          <Text fz="xs" c="dimmed">
            {vehicle.model}
          </Text>
        </Flex>
      </Table.Td>
      <Table.Td>{vehicle.category}</Table.Td>
      <Table.Td>{`${lang.money_symbol}${vehicle.basePrice.toLocaleString(
        "en-US"
      )}`}</Table.Td>
      <Table.Td>{vehicle.dealerships.length}</Table.Td>
      <Table.Td>{vehicle.auction ? lang.yes : lang.no}</Table.Td>
      <Table.Td>{vehicle.warehouse ? lang.yes : lang.no}</Table.Td>
      <Table.Td>
        <Group>
          <Tooltip label={lang.edit_vehicle} color="dark">
            <ActionIcon
              variant="transparent"
              color="cyan"
              size="xs"
              onClick={() => {
                handleEdit(vehicle);
              }}
            >
              <IconEdit />
            </ActionIcon>
          </Tooltip>
          <Tooltip label={lang.put_for_auction} color="dark">
            <ActionIcon
              variant="transparent"
              size="xs"
              color="teal"
              onClick={() => {
                handleAuction(vehicle);
              }}
            >
              <IconGavel />
            </ActionIcon>
          </Tooltip>
          <Tooltip label={lang.delete_vehicle} color="dark">
            <ActionIcon
              variant="transparent"
              size="xs"
              color="red"
              onDoubleClick={() => {
                handleDelete(vehicle.model);
              }}
            >
              <IconTrash />
            </ActionIcon>
          </Tooltip>
        </Group>
      </Table.Td>
    </Table.Tr>
  ));

  return (
    <Table
      classNames={classes}
      horizontalSpacing="md"
      verticalSpacing="xs"
      stickyHeader
      highlightOnHover
      withRowBorders
      layout="fixed"
    >
      <Table.Thead>
        <Table.Tr>
          <Table.Th w={40}>
            <Checkbox
              onChange={toggleAll}
              checked={selectedRows.length === vehicles.length}
              indeterminate={
                selectedRows.length > 0 &&
                selectedRows.length !== vehicles.length
              }
              size="xs"
            />
          </Table.Th>
          <Table.Th />
          <Table.Th>{lang.vehicle}</Table.Th>
          <Table.Th>{lang.category}</Table.Th>
          <Table.Th>{lang.base_price}</Table.Th>
          <Table.Th>{lang.dealerships}</Table.Th>
          <Table.Th>{lang.auction}</Table.Th>
          <Table.Th>{lang.warehouse}</Table.Th>
          <Table.Th>{lang.actions}</Table.Th>
        </Table.Tr>
      </Table.Thead>
      <Table.Tbody>{rows}</Table.Tbody>
    </Table>
  );
};
