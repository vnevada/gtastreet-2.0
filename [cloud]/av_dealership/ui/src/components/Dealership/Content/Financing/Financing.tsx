import { useEffect, useState } from "react";
import {
  Group,
  Text,
  TextInput,
  Select,
  Table,
  ScrollArea,
  Badge,
} from "@mantine/core";
import { Loading } from "../../../Loading";
import { fetchNui, isEnvBrowser } from "../../../../hooks/useNuiEvents";
import { useRecoilValue } from "recoil";
import { DealerInfo, Lang } from "../../../../recoil/atoms";
import { IconSearch } from "@tabler/icons-react";
import { ApiFinancing } from "../../../../api/financing";
import { sortData } from "./helpers";
import { TableHeader } from "./TableHeader";
import { useViewportSize } from "@mantine/hooks";
import { Details } from "./Details";
import classes from "./style.module.css";
import global from "../../../global.module.css";
import { FinancingType } from "../../../../types/types";

const Financing = () => {
  const lang: any = useRecoilValue(Lang);
  const [loaded, setLoaded] = useState(false);
  const { name } = useRecoilValue(DealerInfo);
  const [allData, setAllData] = useState<FinancingType[]>([]);
  const [sortedData, setSortedData] = useState<FinancingType[]>([]);
  const [sortBy, setSortBy] = useState<keyof FinancingType | null>(null);
  const [reverseSortDirection, setReverseSortDirection] = useState(false);
  const [currentContract, setCurrentContract] = useState<FinancingType>(
    ApiFinancing[0]
  );
  const [showDetails, setShowDetails] = useState(false);
  const [search, setSearch] = useState("");
  const { height } = useViewportSize();
  const handleSearchChange = (event: React.ChangeEvent<HTMLInputElement>) => {
    const value = event.currentTarget.value;
    setSearch(value);
    setSortedData(
      sortData(allData, {
        sortBy,
        reversed: reverseSortDirection,
        search: value,
      })
    );
  };
  const setSorting = (field: keyof FinancingType) => {
    const reversed = field === sortBy ? !reverseSortDirection : false;
    setReverseSortDirection(reversed);
    setSortBy(field);
    setSortedData(sortData(allData, { sortBy: field, reversed, search }));
  };
  const handleFilter = (value: string | null) => {
    if (!value) {
      setSortedData(allData);
      return;
    }
    const filtered = allData.filter((contract) => contract.type === value);
    setSortedData(filtered);
  };
  const handleDetails = (contract: FinancingType) => {
    setCurrentContract(contract);
    setShowDetails(true);
  };
  const handleClose = () => {
    setShowDetails(false);
  };
  const getVehicleBack = async (plates: string, identifier: string) => {
    setShowDetails(false);
    setLoaded(false);
    const resp = await fetchNui("av_dealership", "getVehicleBack", {
      plates,
      identifier,
      name,
    });
    if (resp) {
      setAllData(resp);
      setSortedData(resp);
    }
    setLoaded(true);
  };
  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui("av_dealership", "getPayments", name);
      if (resp) {
        setAllData(resp);
        setSortedData(resp);
      } else {
        if (isEnvBrowser()) {
          setAllData(ApiFinancing);
          setSortedData(ApiFinancing);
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
      {showDetails && (
        <Details
          contract={currentContract}
          closeModal={handleClose}
          lang={lang}
          getVehicleBack={getVehicleBack}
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
        >{`${sortedData.length} ${lang.contracts}`}</Text>
        <Group ml="auto">
          <TextInput
            classNames={global}
            placeholder={lang.search}
            leftSection={<IconSearch size={16} stroke={1.5} />}
            value={search}
            onChange={handleSearchChange}
            size="xs"
            ml="auto"
            w={200}
          />
          <Select
            classNames={{
              input: global.input,
              dropdown: global.dropdown,
              option: global.option,
            }}
            data={[
              { value: "1", label: lang.up_to_date },
              { value: "2", label: lang.late },
              { value: "3", label: lang.to_repossess },
            ]}
            placeholder={lang.status}
            size="xs"
            onChange={handleFilter}
          />
        </Group>
      </Group>
      <ScrollArea
        classNames={global}
        type="hover"
        scrollbars={"y"}
        scrollbarSize={6}
        offsetScrollbars
        h={height > 900 ? `calc(90%)` : `calc(85%)`}
        mt="sm"
      >
        <Table
          classNames={classes}
          horizontalSpacing="md"
          verticalSpacing="xs"
          highlightOnHover
          withRowBorders
          layout="fixed"
        >
          <Table.Thead>
            <Table.Tr>
              <TableHeader
                sorted={sortBy === "customer"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("customer")}
              >
                {lang.customer}
              </TableHeader>
              <TableHeader
                sorted={sortBy === "vehicle"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("vehicle")}
              >
                {lang.vehicle}
              </TableHeader>
              <TableHeader
                sorted={sortBy === "plates"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("plates")}
              >
                {lang.plates}
              </TableHeader>
              <TableHeader
                sorted={sortBy === "totalPrice"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("totalPrice")}
              >
                {lang.totalPrice}
              </TableHeader>
              <TableHeader
                sorted={sortBy === "phone"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("phone")}
              >
                {lang.customer_phone}
              </TableHeader>
              <TableHeader
                sorted={sortBy === "sellerName"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("sellerName")}
              >
                {lang.sellerName}
              </TableHeader>
              <TableHeader
                sorted={sortBy === "type"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("type")}
              >
                {lang.status}
              </TableHeader>
            </Table.Tr>
          </Table.Thead>
          <Table.Tbody>
            {sortedData.length > 0 &&
              sortedData.map((row) => (
                <Table.Tr
                  key={row.plates}
                  style={{ cursor: "pointer" }}
                  onClick={() => {
                    handleDetails(row);
                  }}
                >
                  <Table.Td>{row.customer}</Table.Td>
                  <Table.Td>{row.vehicle}</Table.Td>
                  <Table.Td>{row.plates}</Table.Td>
                  <Table.Td>
                    {`${lang.money_symbol}${Number(
                      row.totalPrice
                    ).toLocaleString("en-US")}`}
                  </Table.Td>
                  <Table.Td>{row.phone}</Table.Td>
                  <Table.Td>{row.sellerName}</Table.Td>
                  <Table.Td>
                    <Badge
                      size="sm"
                      color={row.color ?? "green"}
                      variant="subtle"
                    >
                      {row.status}
                    </Badge>
                  </Table.Td>
                </Table.Tr>
              ))}
          </Table.Tbody>
        </Table>
      </ScrollArea>
    </>
  );
};

export default Financing;
