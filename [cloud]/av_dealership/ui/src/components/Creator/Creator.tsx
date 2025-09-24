import {
  Box,
  Group,
  Button,
  NumberInput,
  Select,
  Text,
  TextInput,
  Stack,
  ScrollArea,
  Switch,
  Accordion,
  Checkbox,
  AccordionControlProps,
  Center,
  ActionIcon,
  Kbd,
  Tooltip,
  MultiSelect,
} from "@mantine/core";
import { IconPlus, IconTrash, IconMapPin } from "@tabler/icons-react";
import { useEffect, useState } from "react";
import { DealerType, DealerZones, ZoneType } from "./types";
import { fetchNui, isEnvBrowser, useNuiEvent } from "../../hooks/useNuiEvents";
import { Loading } from "../Loading";
import { SelectType } from "../../types/types";
import classes from "./style.module.css";
import { useRecoilValue } from "recoil";
import { Lang } from "../../recoil/atoms";

interface CustomAccordionControlProps extends AccordionControlProps {
  zoneType: keyof DealerZones;
}

export const Creator = () => {
  const lang: any = useRecoilValue(Lang);
  const [loaded, setLoaded] = useState(isEnvBrowser());
  const [opacity, setOpacity] = useState(1.0);
  const [exists, setExists] = useState(false);
  const [allAccounts, setAllAccounts] = useState([]);
  const [jobsList, setJobsList] = useState<SelectType[]>([]);
  const [dealerInfo, setDealerInfo] = useState<DealerType>({
    job: "",
    truckSpawn: [],
    managementCoords: [],
    testCoords: [],
    financeDesk: [],
    showroom: [],
    buyZone: [],
    preowned: false,
    color: 3,
    sprite: 326,
    accounts: [],
  });
  const [confirmed, setConfirmed] = useState(false);
  const zones: ZoneType[] = [
    {
      zoneType: "truckSpawn",
      title: lang.zones.truck_title,
      description: lang.zones.truck_description,
    },
    {
      zoneType: "managementCoords",
      title: lang.zones.management_title,
      description: lang.zones.management_description,
    },
    {
      zoneType: "testCoords",
      title: lang.zones.test_vehicle_title,
      description: lang.zones.test_vehicle_description,
    },
    {
      zoneType: "financeDesk",
      title: lang.zones.finance_title,
      description: lang.zones.finance_description,
    },
    {
      zoneType: "showroom",
      title: lang.zones.showroom_title,
      description: lang.zones.showroom_description,
    },
    {
      zoneType: "buyZone",
      title: lang.zones.customer_title,
      description: lang.zones.customer_description,
    },
  ];
  const handleNewZone = async (type: keyof DealerZones) => {
    setOpacity(0.25);
    const resp = await fetchNui("av_dealership", "newZone", type);
    if (resp) {
      const existingZones = dealerInfo[type] ?? [];
      setDealerInfo({
        ...dealerInfo,
        [type]: [...existingZones, resp],
      });
    }

    setOpacity(1.0);
  };

  const handleRemove = (type: keyof DealerZones, identifier: string) => {
    const updated = dealerInfo[type].filter(
      (item) => item.identifier !== identifier
    );
    setDealerInfo({ ...dealerInfo, [type]: updated });
  };
  const handleField = (
    type: string,
    value: string | number | boolean | string[]
  ) => {
    setDealerInfo({ ...dealerInfo, [type]: value });
  };
  useNuiEvent("enableMouse", () => {
    setOpacity(1.0);
  });
  useNuiEvent("setCreator", (data: any) => {
    if (data.jobs) {
      setJobsList(data.jobs);
    }
    if (data.allAccounts) {
      setAllAccounts(data.allAccounts);
    }
    if (data.dealership) {
      setDealerInfo(data.dealership);
      setExists(true);
    }
    setTimeout(() => {
      setLoaded(true);
    }, 100);
  });
  function AccordionControl({
    zoneType,
    ...props
  }: CustomAccordionControlProps) {
    return (
      <Center>
        <Accordion.Control {...props} />
        <ActionIcon
          size="lg"
          variant="transparent"
          color="teal"
          onClick={() => handleNewZone(zoneType)}
        >
          <IconPlus size={16} />
        </ActionIcon>
      </Center>
    );
  }
  useEffect(() => {
    const onKeyDown = (e: KeyboardEvent) => {
      if (e.code === "KeyZ") {
        fetchNui("av_dealership", "mouse");
        setOpacity(0.25);
      }
    };
    window.addEventListener("keydown", onKeyDown);
    return () => window.removeEventListener("keydown", onKeyDown);
  }, []);

  return (
    <Box className={classes.container}>
      <Box className={classes.box} opacity={opacity}>
        {loaded ? (
          <>
            <Text ta="center" fw={600} c="gray" p="sm">
              {lang.create_dealership}
            </Text>
            <ScrollArea
              classNames={classes}
              offsetScrollbars
              h={"55vh"}
              type="hover"
              scrollbars="y"
              scrollbarSize={6}
            >
              <Stack p="md">
                <TextInput
                  classNames={classes}
                  label={lang.dealership_name}
                  defaultValue={dealerInfo.label ?? ""}
                  withAsterisk
                  size="sm"
                  disabled={exists}
                  onChange={(e) => {
                    handleField("label", e.target.value);
                  }}
                />
                {!exists && (
                  <Select
                    classNames={{
                      input: classes.input,
                      dropdown: classes.dropdown,
                      option: classes.option,
                    }}
                    label={lang.authorized_job}
                    value={dealerInfo.job}
                    withAsterisk
                    size="sm"
                    allowDeselect
                    searchable
                    data={jobsList}
                    onChange={(e) => {
                      handleField("job", e ?? "nojob");
                    }}
                  />
                )}
                <Group grow>
                  <NumberInput
                    classNames={classes}
                    label={lang.blip_sprite}
                    placeholder="326"
                    defaultValue={dealerInfo.sprite}
                    withAsterisk
                    size="sm"
                    allowDecimal={false}
                    allowNegative={false}
                    allowLeadingZeros={false}
                    min={1}
                    max={999}
                    onChange={(e) => {
                      handleField("sprite", e);
                    }}
                  />
                  <NumberInput
                    classNames={classes}
                    label={lang.blip_color}
                    defaultValue={dealerInfo.color}
                    placeholder="3"
                    withAsterisk
                    size="sm"
                    allowDecimal={false}
                    allowNegative={false}
                    allowLeadingZeros={false}
                    min={1}
                    max={999}
                    onChange={(e) => {
                      handleField("color", e);
                    }}
                  />
                </Group>
                {!exists && (
                  <NumberInput
                    classNames={classes}
                    label={lang.starting_funds}
                    description={lang.funds_description}
                    size="sm"
                    max={999999999999999}
                    allowDecimal={false}
                    allowNegative={false}
                    allowLeadingZeros={false}
                    prefix={lang.money_symbol}
                    thousandSeparator
                    onChange={(e) => {
                      handleField("funds", e);
                    }}
                  />
                )}
                <MultiSelect
                  description={lang.payment_description}
                  classNames={{
                    input: classes.input,
                    dropdown: classes.dropdown,
                    option: classes.option,
                  }}
                  label={lang.payment_methods}
                  defaultValue={dealerInfo.accounts}
                  withAsterisk
                  size="sm"
                  searchable
                  data={allAccounts}
                  onChange={(e) => {
                    handleField("accounts", e);
                  }}
                />
                <Switch
                  classNames={classes}
                  label={lang.pre_owned}
                  labelPosition="left"
                  size="sm"
                  defaultChecked={dealerInfo.preowned}
                  c="gray"
                  fw={600}
                  onChange={(e) => {
                    handleField("preowned", e.currentTarget.checked);
                  }}
                />
                <Text fw={600} c="gray" fz="sm">
                  {lang.dealership_zones}
                </Text>
                <Accordion classNames={classes}>
                  {zones.map((zone) => (
                    <Accordion.Item value={zone.zoneType}>
                      <AccordionControl zoneType={zone.zoneType}>
                        <Text fz="sm" fw={500} c="gray">{`${zone.title}: ${
                          dealerInfo[zone.zoneType]?.length ?? 0
                        }`}</Text>
                        <Text c="dimmed" fz="xs">
                          {zone.description}
                        </Text>
                      </AccordionControl>
                      <Accordion.Panel>
                        {dealerInfo[zone.zoneType]?.length > 0 ? (
                          <Stack>
                            {dealerInfo[zone.zoneType].map((box) => (
                              <Group grow>
                                <Text fz="xs" c="gray.6">
                                  {box.identifier}
                                </Text>
                                <Group gap="xs" ml="auto">
                                  <Tooltip label={lang.teleport} color="dark.4">
                                    <ActionIcon
                                      size="xs"
                                      variant="transparent"
                                      color="cyan"
                                      onClick={() => {
                                        fetchNui(
                                          "av_dealership",
                                          "teleport",
                                          box
                                        );
                                      }}
                                    >
                                      <IconMapPin />
                                    </ActionIcon>
                                  </Tooltip>
                                  <Tooltip
                                    label={lang.delete_zone}
                                    color="dark.4"
                                  >
                                    <ActionIcon
                                      size="xs"
                                      variant="transparent"
                                      color="red"
                                      onDoubleClick={() => {
                                        handleRemove(
                                          zone.zoneType,
                                          box.identifier
                                        );
                                      }}
                                    >
                                      <IconTrash />
                                    </ActionIcon>
                                  </Tooltip>
                                </Group>
                              </Group>
                            ))}
                          </Stack>
                        ) : (
                          <>
                            <Text c="dimmed" fz="xs">
                              {`${zone.title} is empty.`}
                            </Text>
                          </>
                        )}
                      </Accordion.Panel>
                    </Accordion.Item>
                  ))}
                </Accordion>
              </Stack>
            </ScrollArea>
            <Stack p="md">
              <Checkbox
                classNames={classes}
                label={lang.confirmation}
                color="blue.5"
                size="sm"
                onChange={(event) => setConfirmed(event.currentTarget.checked)}
              />
              <Group grow>
                <Button
                  disabled={!confirmed}
                  color="teal"
                  onClick={() => {
                    fetchNui("av_dealership", "finishDealership", dealerInfo);
                  }}
                >
                  {lang.buttons.confirm}
                </Button>
                <Button
                  color="red"
                  variant="transparent"
                  onClick={() => {
                    fetchNui("av_dealership", "closeCreator");
                  }}
                >
                  {lang.buttons.cancel}
                </Button>
              </Group>
            </Stack>
            <Box className={classes.cursorBox}>
              <Kbd size="sm" pl="sm" pr="sm" opacity="0.75">
                {lang.toggle_menu}
              </Kbd>
            </Box>
          </>
        ) : (
          <Box h={"60vh"}>
            <Loading />
          </Box>
        )}
      </Box>
    </Box>
  );
};
