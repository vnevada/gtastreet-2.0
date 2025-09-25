import {
  Group,
  Text,
  Button,
  Table,
  ScrollArea,
  ActionIcon,
  Tooltip,
} from "@mantine/core";
import { useViewportSize } from "@mantine/hooks";
import { useEffect, useState } from "react";
import { Loading } from "../../Loading";
import { IconEdit, IconTools, IconTrash } from "@tabler/icons-react";
import { fetchNui, isEnvBrowser } from "../../../hooks/useNuiEvents";
import { ApiDealerships } from "../../../api/dealerships";
import { DealershipType } from "./types";
import { useRecoilValue } from "recoil";
import { Lang } from "../../../recoil/atoms";
import { ModalType, SelectType } from "../../../types/types";
import { ModalMenu } from "../../Dealership/ModalMenu/ModalMenu";
import classes from "./style.module.css";
import global from "../../global.module.css";

const Dealerships = () => {
  const lang: any = useRecoilValue(Lang);
  const [loaded, setLoaded] = useState(false);
  const [allDealerships, setAllDealerships] = useState<DealershipType[]>([]);
  const [allJobs, setAllJobs] = useState<SelectType[]>([]);
  const [allAccounts, setAllAccounts] = useState([]);
  const { height } = useViewportSize();
  const [modal, setModal] = useState<ModalType>({
    state: false,
    info: {
      title: "",
      options: [],
    },
  });
  const handleDelete = (dealership: DealershipType) => {
    setModal({
      state: true,
      info: {
        title: dealership.label,
        options: [
          {
            type: "info",
            description: lang.delete_confirmation,
            size: "sm",
          },
        ],
        extraData: { event: "deleteDealership", name: dealership.name },
        button: lang.buttons.confirm,
      },
    });
  };
  const handleEdit = (dealership: DealershipType) => {
    setModal({
      state: true,
      info: {
        title: dealership.label,
        options: [
          {
            name: "label",
            type: "text",
            title: lang.label,
            default: dealership.label,
          },
          {
            name: "funds",
            type: "number",
            title: lang.funds,
            default: dealership.funds,
          },
          {
            name: "job",
            type: "select",
            title: lang.job,
            options: allJobs,
            default: dealership.job,
            searchable: true,
          },
          {
            name: "accounts",
            type: "multiselect",
            title: lang.payment_methods,
            options: allAccounts,
            default: dealership.accounts,
            searchable: true,
          },
          {
            name: "preowned",
            type: "switch",
            title: lang.pre_owned,
            default: dealership.preowned,
            style: { marginTop: "5px" },
          },
        ],
        extraData: { event: "editDealership", name: dealership.name },
        button: lang.buttons.save,
      },
    });
  };
  const modalCallback = async (data?: any) => {
    if (!data) {
      setModal({ ...modal, state: false });
      return;
    }
    setModal({ ...modal, state: false });
    const { extraData } = data;
    const resp = await fetchNui("av_dealership", extraData.event, data);
    if (!resp) return;
    setAllDealerships(resp);
  };

  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui("av_dealership", "getDealerships");
      if (resp) {
        setAllDealerships(resp.dealerships);
        setAllJobs(resp.allJobs);
        setAllAccounts(resp.allAccounts);
      } else {
        if (isEnvBrowser()) {
          setAllDealerships(ApiDealerships);
          setAllJobs([
            { value: "dealership1", label: "Dealership Job 1" },
            { value: "dealership2", label: "Dealership Job 1" },
          ]);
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
        >{`${allDealerships.length} ${lang.dealerships}`}</Text>
        <Button
          size="xs"
          color="teal"
          ml="auto"
          onClick={() => {
            fetchNui("av_dealership", "showCreator");
          }}
        >
          {lang.buttons.create_dealership}
        </Button>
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
              <Table.Th>{lang.name}</Table.Th>
              <Table.Th>{lang.funds}</Table.Th>
              <Table.Th>{lang.job}</Table.Th>
              <Table.Th>{lang.actions}</Table.Th>
            </Table.Tr>
          </Table.Thead>
          <Table.Tbody>
            {allDealerships.map((dealership) => (
              <Table.Tr key={dealership.name}>
                <Table.Td>{dealership.label}</Table.Td>
                <Table.Td>{`${lang.money_symbol}${
                  dealership.funds
                    ? dealership.funds.toLocaleString("en-US")
                    : 0
                }`}</Table.Td>
                <Table.Td>{dealership.job}</Table.Td>
                <Table.Td>
                  <Group>
                    <Tooltip label={lang.edit_dealership} color="dark.5">
                      <ActionIcon
                        variant="transparent"
                        size="sm"
                        color="teal"
                        onClick={() => {
                          handleEdit(dealership);
                        }}
                      >
                        <IconEdit style={{ height: "16px", width: "16px" }} />
                      </ActionIcon>
                    </Tooltip>
                    <Tooltip label={lang.edit_zones} color="dark.5">
                      <ActionIcon
                        variant="transparent"
                        size="sm"
                        color="violet"
                        onClick={() => {
                          fetchNui(
                            "av_dealership",
                            "editZones",
                            dealership.name
                          );
                        }}
                      >
                        <IconTools style={{ height: "16px", width: "16px" }} />
                      </ActionIcon>
                    </Tooltip>
                    <Tooltip label={lang.delete_dealership} color="dark.5">
                      <ActionIcon
                        variant="transparent"
                        size="sm"
                        color="red.4"
                        onClick={() => {
                          handleDelete(dealership);
                        }}
                      >
                        <IconTrash style={{ height: "16px", width: "16px" }} />
                      </ActionIcon>
                    </Tooltip>
                  </Group>
                </Table.Td>
              </Table.Tr>
            ))}
          </Table.Tbody>
        </Table>
      </ScrollArea>
    </>
  );
};

export default Dealerships;
