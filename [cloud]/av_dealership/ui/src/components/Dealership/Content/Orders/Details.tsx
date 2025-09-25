import { Modal, Text, Table, Image, Group } from "@mantine/core";
import { OrdersType } from "../../../../types/types";
import global from "../../../global.module.css";
import { formatTimestamp } from "../../../../hooks/formatTime";
import { useEffect, useState } from "react";
import { Loading } from "../../../Loading";
import { fetchNui } from "../../../../hooks/useNuiEvents";
import { useRecoilValue } from "recoil";
import { Lang } from "../../../../recoil/atoms";

interface Properties {
  order: OrdersType;
  closeModal: () => void;
}

export const Details = ({ order, closeModal }: Properties) => {
  const lang: any = useRecoilValue(Lang);
  const [loaded, setLoaded] = useState(false);
  const [rows, setRows] = useState([]);
  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui("av_dealership", "getContractDetails", {
        vehicles: order.vehicles,
      });
      if (resp) {
        const data = resp.map((vehicle: any) => (
          <Table.Tr key={vehicle.model}>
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
                fallbackSrc="./vehicle_default.png"
                fit="scale-down"
              />
            </Table.Td>
            <Table.Td>{vehicle.label}</Table.Td>
            <Table.Td>{vehicle.amount}</Table.Td>
          </Table.Tr>
        ));
        setRows(data);
      }
      setTimeout(() => {
        setLoaded(true);
      }, 100);
    };
    fetchData();
  }, []);

  return (
    <Modal
      classNames={global}
      opened
      onClose={closeModal}
      title={lang.contract_details}
      centered
    >
      {loaded ? (
        <>
          <Group>
            <Text fz="sm">{`${lang.started}:`}</Text>
            <Text fz="sm" c="dimmed">
              {order.started
                ? `${formatTimestamp(Number(order.started))}`
                : lang.no}
            </Text>
          </Group>
          <Group>
            <Text fz="sm">{`${lang.employee}:`}</Text>
            <Text fz="sm" c="dimmed">
              {order.employee ? order.employee : `No`}
            </Text>
          </Group>
          <Group>
            <Text fz="sm">{`${lang.vehicles}:`}</Text>
            <Text fz="sm" c="dimmed">
              {order.vehicles.length}
            </Text>
          </Group>
          <Table striped withRowBorders={false}>
            <Table.Thead>
              <Table.Tr>
                <Table.Th></Table.Th>
                <Table.Th>{lang.vehicle}</Table.Th>
                <Table.Th>{lang.amount}</Table.Th>
              </Table.Tr>
            </Table.Thead>
            <Table.Tbody>{rows}</Table.Tbody>
          </Table>
        </>
      ) : (
        <Loading />
      )}
    </Modal>
  );
};
