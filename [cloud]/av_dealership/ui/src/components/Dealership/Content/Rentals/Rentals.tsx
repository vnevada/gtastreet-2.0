import { useEffect, useState } from "react";
import { Group, Text, TextInput, ScrollArea, Table } from "@mantine/core";
import { Loading } from "../../../Loading";
import { fetchNui, isEnvBrowser } from "../../../../hooks/useNuiEvents";
import { useRecoilValue } from "recoil";
import { sortData } from "./helpers";
import { TableHeader } from "./TableHeader";
import { useViewportSize } from "@mantine/hooks";
import { IconSearch } from "@tabler/icons-react";
import { DealerInfo, Lang } from "../../../../recoil/atoms";
import { ApiRentals } from "../../../../api/rentals";
import { RentalType } from "../../../../types/types";
import classes from "./style.module.css";
import global from "../../../global.module.css";

const Rentals = () => {
  const lang: any = useRecoilValue(Lang);
  const { name } = useRecoilValue(DealerInfo);
  const [allRentals, setAllRentals] = useState<RentalType[]>([]);
  const [sortedData, setSortedData] = useState<RentalType[]>([]);
  const [sortBy, setSortBy] = useState<keyof RentalType | null>(null);
  const [reverseSortDirection, setReverseSortDirection] = useState(false);
  const { height } = useViewportSize();
  const [loaded, setLoaded] = useState(false);
  const [search, setSearch] = useState("");

  const handleSearchChange = (event: React.ChangeEvent<HTMLInputElement>) => {
    const value = event.currentTarget.value;
    setSearch(value);
    setSortedData(
      sortData(allRentals, {
        sortBy,
        reversed: reverseSortDirection,
        search: value,
      })
    );
  };
  const setSorting = (field: keyof RentalType) => {
    const reversed = field === sortBy ? !reverseSortDirection : false;
    setReverseSortDirection(reversed);
    setSortBy(field);
    setSortedData(sortData(allRentals, { sortBy: field, reversed, search }));
  };
  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui("av_dealership", "getRentals", name);
      if (resp) {
        setAllRentals(resp);
        setSortedData(resp);
      } else {
        if (isEnvBrowser()) {
          setAllRentals(ApiRentals);
          setSortedData(ApiRentals);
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
        >{`${allRentals.length} ${lang.rentals_title}`}</Text>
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
                sorted={sortBy === "sellerName"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("sellerName")}
              >
                {lang.sellerName}
              </TableHeader>
              <TableHeader
                sorted={sortBy === "rented"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("rented")}
              >
                {lang.rental_date}
              </TableHeader>
              <TableHeader
                sorted={sortBy === "expires"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("expires")}
              >
                {lang.return_date}
              </TableHeader>
              <TableHeader
                sorted={sortBy === "paid"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("paid")}
              >
                {lang.total_paid}
              </TableHeader>
            </Table.Tr>
          </Table.Thead>
          <Table.Tbody>
            {sortedData.length > 0 &&
              sortedData.map((row) => (
                <Table.Tr key={row.plates} style={{ cursor: "pointer" }}>
                  <Table.Td>{row.customer}</Table.Td>
                  <Table.Td>{row.vehicle}</Table.Td>
                  <Table.Td>{row.plates}</Table.Td>
                  <Table.Td>{row.sellerName}</Table.Td>
                  <Table.Td c="dimmed">{row.rented}</Table.Td>
                  <Table.Td c="dimmed">{row.expires}</Table.Td>
                  <Table.Td c="teal.3">{`${
                    lang.money_symbol
                  }${row.paid.toLocaleString("en-US")}`}</Table.Td>
                </Table.Tr>
              ))}
          </Table.Tbody>
        </Table>
      </ScrollArea>
    </>
  );
};

export default Rentals;
