import {
  Card,
  Image,
  Text,
  Group,
  Badge,
  Center,
  Tooltip,
  ActionIcon,
} from "@mantine/core";
import {
  IconSortDescendingLetters,
  IconGauge,
  IconReceipt2,
  IconUsers,
  IconTextPlus,
  IconSteeringWheelFilled,
  IconCalendarDollar,
  IconBox,
} from "@tabler/icons-react";
import { PermissionsType, VehicleType } from "../../../../types/types";
import classes from "./style.module.css";
import { useState } from "react";

interface Properties {
  data: VehicleType;
  addVehicle: (vehicle: VehicleType) => void;
  testVehicle: (vehicle: VehicleType) => void;
  sellVehicle: (vehicle: VehicleType) => void;
  rentVehicle: (vehicle: VehicleType) => void;
  lang: any;
  driveTestOpen: boolean;
  permissions: PermissionsType;
}

const featureIcons = {
  seats: IconUsers,
  speed: IconGauge,
  basePrice: IconReceipt2,
  class: IconSortDescendingLetters,
};

export function FeaturesCard({
  data,
  lang,
  addVehicle,
  testVehicle,
  sellVehicle,
  rentVehicle,
  driveTestOpen,
  permissions,
}: Properties) {
  const [option, setOption] = useState("");
  const displayFeature = (
    field: keyof typeof featureIcons,
    label: string,
    align: boolean
  ) => {
    const Icon = featureIcons[field];
    const value = data[field];

    const formattedValue =
      field === "basePrice" && typeof value === "number"
        ? `${lang.money_symbol}${value.toLocaleString("en-US")} ${label}`
        : value
        ? `${value} ${label}`
        : `${label} N/A`;

    return (
      <Center key={label} ml={align ? "0" : "auto"}>
        <Icon size="1.05rem" className={classes.icon} stroke={1.5} />
        <Text c="gray.2" size="xs">
          {formattedValue}
        </Text>
      </Center>
    );
  };
  const actions = [
    {
      type: "add",
      label: lang.add_to_order,
      icon: IconTextPlus,
      color: "cyan.2",
      event: addVehicle,
      permission: "orders",
    },
    {
      type: "test",
      label: lang.test_drive,
      icon: IconSteeringWheelFilled,
      color: "violet.2",
      event: testVehicle,
      permission: "testDrive",
    },
    {
      type: "sell",
      label: lang.sell_to_player,
      icon: IconReceipt2,
      color: "teal.2",
      event: sellVehicle,
      permission: "sell",
    },
    {
      type: "rent",
      label: lang.rent_to_player,
      icon: IconCalendarDollar,
      color: "pink.2",
      event: rentVehicle,
      permission: "rentals",
    },
  ];
  const imageSrc = data.image
    ? data.image
    : data.photo
    ? data.photo
    : `https://docs.fivem.net/vehicles/${data.model}.webp`;
  const visibleActions = actions.filter((action) => {
    const hasPermission =
      permissions.isBoss ||
      permissions[action.permission as keyof PermissionsType];
    if (!hasPermission) return false;
    if (action.type === "test") {
      return driveTestOpen || data.stock >= 1;
    }
    if (action.type == "add") {
      return data.warehouse;
    }
    return true;
  });
  return (
    <Card withBorder radius="md" className={classes.card}>
      <Card.Section className={classes.section}>
        <Group gap="xs">
          <Tooltip label={lang.current_stock} color="dark.5">
            <IconBox style={{ width: "16px", height: "16px" }} stroke={1.5} />
          </Tooltip>
          <Text fz="xs" c="white">
            {data.stock > 0 ? data.stock : `No Stock`}
          </Text>
        </Group>
      </Card.Section>
      <Card.Section className={classes.imageSection}>
        <Image
          src={imageSrc}
          alt={data.model}
          h={75}
          p={5}
          fallbackSrc="./vehicle_default.png"
          fit="scale-down"
        />
      </Card.Section>
      <Group justify="space-between" wrap="nowrap">
        <div style={{ maxWidth: "65%", overflow: "hidden" }}>
          <Tooltip label={data.label} color="dark.5" position="top-start">
            <Text
              c="gray.2"
              fw={500}
              style={{
                whiteSpace: "nowrap",
                overflow: "hidden",
                textOverflow: "ellipsis",
              }}
            >
              {data.label}
            </Text>
          </Tooltip>
        </div>
        {data.category && (
          <Badge variant="outline" color="cyan.6" style={{ flexShrink: 0 }}>
            {data.category}
          </Badge>
        )}
      </Group>
      <Card.Section className={classes.section}>
        <Text fz="xs" c="dimmed" className={classes.label}>
          {lang.vehicle_info}
        </Text>
        <Group gap="sm" mt="md">
          {displayFeature("seats", lang.passengers, true)}
          {displayFeature("speed", lang.speed_unit, false)}
          {displayFeature("basePrice", lang.base_price, true)}
          {displayFeature("class", lang.class, false)}
        </Group>
      </Card.Section>
      <Card.Section className={classes.section}>
        <Group justify="center" gap="lg">
          {visibleActions.map(({ type, label, icon: Icon, color, event }) => (
            <Tooltip key={label} label={label} color="dark.5">
              <ActionIcon
                size="sm"
                variant="transparent"
                color={option == type ? color : "dark"}
                onClick={() => {
                  event ? event(data) : null;
                }}
                onMouseEnter={() => {
                  setOption(type);
                }}
                onMouseLeave={() => {
                  setOption("");
                }}
                disabled={
                  type === "test" ? !(driveTestOpen || data.stock >= 1) : false
                }
              >
                <Icon style={{ height: "18px" }} />
              </ActionIcon>
            </Tooltip>
          ))}
        </Group>
      </Card.Section>
    </Card>
  );
}
