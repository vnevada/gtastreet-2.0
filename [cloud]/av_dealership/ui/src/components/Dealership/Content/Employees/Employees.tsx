import { useEffect, useState } from "react";
import {
  Tooltip,
  ScrollArea,
  Table,
  Text,
  TextInput,
  Avatar,
  Group,
  ActionIcon,
  Button,
} from "@mantine/core";
import { IconEdit, IconSearch, IconTrash } from "@tabler/icons-react";
import { ApiEmployees } from "../../../../api/employees";
import { TableHeader } from "./TableHeader";
import { sortData } from "./helpers";
import { Employee, ModalType } from "../../../../types/types";
import { useViewportSize } from "@mantine/hooks";
import { Loading } from "../../../Loading";
import { fetchNui, isEnvBrowser } from "../../../../hooks/useNuiEvents";
import { useRecoilValue } from "recoil";
import { DealerInfo, Lang } from "../../../../recoil/atoms";
import { ModalMenu } from "../../ModalMenu/ModalMenu";
import classes from "./style.module.css";
import global from "../../../global.module.css";

const keysToExclude = ["owner", "isBoss"];

type Grade = {
  value: string;
  label: string;
};

function getGradeLabel(gradeName: string, allGrades: Grade[] | Grade): string {
  const gradesArray = Array.isArray(allGrades) ? allGrades : [allGrades];

  const match = gradesArray.find((grade) => grade.value === gradeName);
  return match ? match.label : "N/A";
}

const Employees = () => {
  const lang: any = useRecoilValue(Lang);
  const [loaded, setLoaded] = useState(false);
  const [search, setSearch] = useState("");
  const { name } = useRecoilValue(DealerInfo);
  const [allEmployees, setAllEmployees] = useState(
    isEnvBrowser() ? ApiEmployees : []
  );
  const [allGrades, setAllGrades] = useState([]);
  const [allPermissions, setAllPermissions] = useState([]);
  const [sortedData, setSortedData] = useState(allEmployees);
  const [sortBy, setSortBy] = useState<keyof Employee | null>(null);
  const [reverseSortDirection, setReverseSortDirection] = useState(false);
  const { height } = useViewportSize();
  const [modal, setModal] = useState<ModalType>({
    state: false,
    info: {
      title: "",
      options: [],
    },
  });

  const handleEdit = (employee: any) => {
    const identifier = employee.identifier;
    const permissions = { ...employee.permissions };
    const currentPermissions: string[] = Object.keys(permissions).filter(
      (key) => {
        return permissions[key] === true && !keysToExclude.includes(key);
      }
    );
    setModal({
      ...modal,
      state: true,
      info: {
        title: employee.name,
        options: [
          {
            type: "image",
            image: employee.photo,
            height: 100,
            title: employee.name,
            style: { marginTop: "10px" },
            default: "./user_default.png",
          },
          {
            name: "photo",
            title: lang.photo,
            type: "text",
            default: employee.photo,
          },
          {
            name: "grade",
            title: lang.grade,
            type: "select",
            default: employee.grade,
            options: allGrades,
          },
          {
            name: "permissions",
            title: lang.permissions,
            type: "multiselect",
            default: currentPermissions,
            options: allPermissions,
          },
        ],
        extraData: { event: "updateEmployee", identifier, name },
        button: lang.buttons.confirm,
      },
    });
  };
  const modalCallback = async (data?: any) => {
    setModal({ ...modal, state: false });
    if (!data) {
      return;
    }
    if (data?.extraData) {
      const { event } = data.extraData;
      const resp = await fetchNui("av_dealership", event, data);
      if (resp) {
        setAllEmployees(resp);
        setSortedData(resp);
      }
    }
  };
  const setSorting = (field: keyof Employee) => {
    const reversed = field === sortBy ? !reverseSortDirection : false;
    setReverseSortDirection(reversed);
    setSortBy(field);
    setSortedData(sortData(allEmployees, { sortBy: field, reversed, search }));
  };

  const handleSearchChange = (event: React.ChangeEvent<HTMLInputElement>) => {
    const value = event.currentTarget.value;
    setSearch(value);
    setSortedData(
      sortData(allEmployees, {
        sortBy,
        reversed: reverseSortDirection,
        search: value,
      })
    );
  };

  const fireEmployee = (employee: any) => {
    const identifier = employee.identifier;
    setModal({
      ...modal,
      state: true,
      info: {
        title: `${lang.buttons.fire_employee} ${employee.name}`,
        options: [
          {
            type: "info",
            description: lang.fire_confirmation,
            size: "sm",
          },
        ],
        button: lang.buttons.confirm,
        extraData: { event: "fireEmployee", identifier, name },
      },
    });
  };

  const handleHire = async () => {
    setLoaded(false);
    const resp = await fetchNui("av_dealership", "hireEmployee", name);
    if (resp) {
      setAllEmployees(resp);
      setSortedData(resp);
    }
    setLoaded(true);
  };
  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui("av_dealership", "getEmployees", name);
      if (resp) {
        setAllEmployees(resp.employees);
        setSortedData(resp.employees);
        setAllGrades(resp.allGrades);
        setAllPermissions(resp.allPermissions);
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
        >{`${sortedData.length} ${lang.employees}`}</Text>
        <TextInput
          classNames={global}
          placeholder={lang.search_by_name}
          leftSection={<IconSearch size={16} stroke={1.5} />}
          value={search}
          onChange={handleSearchChange}
          size="xs"
          ml="auto"
          miw={255}
        />
        <Button size="xs" color="teal" onClick={handleHire}>
          {lang.buttons.hire_employee}
        </Button>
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
          stickyHeader
          highlightOnHover
          withRowBorders
          layout="auto"
        >
          <Table.Thead>
            <Table.Tr>
              <Table.Thead />
              <TableHeader
                sorted={sortBy === "name"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("name")}
              >
                {lang.name}
              </TableHeader>
              <TableHeader
                sorted={sortBy === "grade"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("grade")}
              >
                {lang.grade}
              </TableHeader>
              <TableHeader
                sorted={sortBy === "orders"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("orders")}
              >
                {lang.orders}
              </TableHeader>
              <TableHeader
                sorted={sortBy === "sold"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("sold")}
              >
                {lang.vehicles_sold}
              </TableHeader>
              <TableHeader
                sorted={sortBy === "monthly"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("monthly")}
              >
                {lang.month_revenue}
              </TableHeader>
              <TableHeader
                sorted={sortBy === "total"}
                reversed={reverseSortDirection}
                onSort={() => setSorting("total")}
              >
                {lang.total_revenue}
              </TableHeader>
              <Table.Th className={classes.th}>
                <Text fw={500} fz="sm">
                  {lang.actions}
                </Text>
              </Table.Th>
            </Table.Tr>
          </Table.Thead>
          <Table.Tbody>
            {sortedData.length > 0 &&
              sortedData.map((row) => (
                <Table.Tr key={row.name}>
                  <Table.Td w={40}>
                    <Avatar src={row.photo} />
                  </Table.Td>
                  <Table.Td>{row.name}</Table.Td>
                  <Table.Td>{getGradeLabel(row.grade, allGrades)}</Table.Td>
                  <Table.Td>{row.orders}</Table.Td>
                  <Table.Td>{row.sold}</Table.Td>
                  <Table.Td>{`${lang.money_symbol}${row.monthly.toLocaleString(
                    "en-US"
                  )}`}</Table.Td>
                  <Table.Td>{`${lang.money_symbol}${row.total.toLocaleString(
                    "en-US"
                  )}`}</Table.Td>
                  <Table.Td>
                    <Group>
                      <Tooltip label={lang.edit_employee} color="dark.5">
                        <ActionIcon
                          size="xs"
                          variant="transparent"
                          onClick={() => {
                            handleEdit(row);
                          }}
                        >
                          <IconEdit />
                        </ActionIcon>
                      </Tooltip>
                      <Tooltip label={lang.terminate_contract} color="dark.5">
                        <ActionIcon
                          size="xs"
                          variant="transparent"
                          c="red"
                          onDoubleClick={() => {
                            fireEmployee(row);
                          }}
                        >
                          <IconTrash />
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

export default Employees;
