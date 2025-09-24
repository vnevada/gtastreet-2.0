import {
  Group,
  Stack,
  Text,
  Flex,
  ScrollArea,
  Select,
  ActionIcon,
  Tooltip,
} from "@mantine/core";
import { useEffect, useState } from "react";
import { useRecoilValue } from "recoil";
import { DealerInfo, Lang } from "../../../../recoil/atoms";
import { Loading } from "../../../Loading";
import { fetchNui, isEnvBrowser } from "../../../../hooks/useNuiEvents";
import { ApiOrders } from "../../../../api/orders";
import { OrdersType } from "../../../../types/types";
import { useViewportSize } from "@mantine/hooks";
import { IconPlayerPlay, IconRotate2, IconList } from "@tabler/icons-react";
import { Details } from "./Details";
import classes from "./styles.module.css";
import global from "../../../global.module.css";
import { formatTimestamp } from "../../../../hooks/formatTime";

const Orders = () => {
  const lang: any = useRecoilValue(Lang);
  const { name, myIdentifier } = useRecoilValue(DealerInfo);
  const [loaded, setLoaded] = useState(false);
  const [allOrders, setAllOrders] = useState<OrdersType[]>([]);
  const [filtered, setFiltered] = useState(allOrders);
  const { height } = useViewportSize();
  const [currentOrder, setCurrentOrder] = useState<OrdersType>({
    employee: false,
    employeeIdentifier: false,
    identifier: "abc",
    started: false,
    vehicles: [],
    created: 0,
  });
  const [showModal, setShowModal] = useState(false);

  const handleFilter = (e: string | null) => {
    if (!e) {
      setFiltered(allOrders);
      return;
    }
    if (e == "available") {
      const available = allOrders.filter((order) => order.started === false);
      setFiltered(available);
    } else {
      const activeWithInfo = allOrders.filter(
        (order) => order.started !== false
      );
      setFiltered(activeWithInfo);
    }
  };

  const handleDetails = (order: OrdersType) => {
    setCurrentOrder(order);
    setShowModal(true);
  };

  const closeModal = () => {
    setShowModal(false);
  };
  const handleStart = async (identifier: string) => {
    setLoaded(false);
    const resp = await fetchNui("av_dealership", "startOrder", {
      identifier,
      name,
    });
    if (resp) {
      setAllOrders(resp);
      setFiltered(resp);
    }
    setTimeout(() => {
      setLoaded(true);
    }, 100);
  };
  const handleCancel = async (identifier: string) => {
    const resp = await fetchNui("av_dealership", "cancelOrder", {
      identifier,
      name,
    });
    if (resp) {
      setAllOrders(resp);
      setFiltered(resp);
    }
  };
  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui("av_dealership", "getOrders", name);
      if (resp) {
        setAllOrders(resp);
        setFiltered(resp);
      } else {
        if (isEnvBrowser()) {
          setAllOrders(ApiOrders);
          setFiltered(ApiOrders);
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
      {showModal && <Details order={currentOrder} closeModal={closeModal} />}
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
        >{`${allOrders.length} ${lang.orders_header}`}</Text>
        <Select
          classNames={global}
          ml="auto"
          size="xs"
          placeholder={lang.filter}
          data={[
            { value: "available", label: lang.available },
            { value: "started", label: lang.in_progress },
          ]}
          allowDeselect
          onChange={(e) => {
            handleFilter(e);
          }}
        />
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
        <Stack>
          {filtered.map((order) => (
            <Group className={classes.card} p="sm" grow>
              <Flex direction="column" gap={0}>
                <Text c="white" fz="sm">
                  {order.employee ? order.employee : "N/A"}
                </Text>
                <Text c="dimmed" fz="xs">
                  {lang.current_employee}
                </Text>
              </Flex>
              <Flex direction="column" gap={0}>
                <Text fz="sm" c="white">
                  {order.vehicles.length}
                </Text>
                <Text c="dimmed" fz="xs">
                  {lang.vehicles}
                </Text>
              </Flex>
              <Flex direction="column" gap={0}>
                <Text fz="sm" c="white">
                  {formatTimestamp(order.created, "MM/DD/YYYY")}
                </Text>
                <Text c="dimmed" fz="xs">
                  {lang.created}
                </Text>
              </Flex>
              <Flex direction="column" gap={0}>
                <Text fz="sm" c={order.started ? `red.3` : `teal.3`}>
                  {order.started ? lang.in_progress : lang.available}
                </Text>
                <Text c="dimmed" fz="xs">
                  {lang.status}
                </Text>
              </Flex>
              <Group>
                {order.started ? (
                  <>
                    {order.employeeIdentifier == myIdentifier && (
                      <>
                        <Tooltip label={lang.cancel_contract} color="dark.5">
                          <ActionIcon
                            variant="transparent"
                            size="xs"
                            color="red.4"
                            onDoubleClick={() => {
                              handleCancel(order.identifier);
                            }}
                          >
                            <IconRotate2 />
                          </ActionIcon>
                        </Tooltip>
                      </>
                    )}
                  </>
                ) : (
                  <Tooltip label={lang.start_contract} color="dark.5">
                    <ActionIcon
                      variant="transparent"
                      size="xs"
                      color="teal.4"
                      onClick={() => {
                        handleStart(order.identifier);
                      }}
                    >
                      <IconPlayerPlay />
                    </ActionIcon>
                  </Tooltip>
                )}
                <Tooltip label={lang.contract_details} color="dark.5">
                  <ActionIcon
                    variant="transparent"
                    size="xs"
                    color="cyan.4"
                    onClick={() => {
                      handleDetails(order);
                    }}
                  >
                    <IconList />
                  </ActionIcon>
                </Tooltip>
              </Group>
            </Group>
          ))}
        </Stack>
      </ScrollArea>
    </>
  );
};

export default Orders;
