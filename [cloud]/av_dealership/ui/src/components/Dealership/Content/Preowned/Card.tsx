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
  IconSteeringWheelFilled,
  IconCalendarDollar,
} from "@tabler/icons-react";
import { PermissionsType, VehicleType } from "../../../../types/types";
import classes from "./style.module.css";
import { useState } from "react";
import { fetchNui } from "../../../../hooks/useNuiEvents";

interface Properties {
  data: VehicleType;
  testVehicle: (vehicle: VehicleType) => void;
  sellVehicle: (vehicle: VehicleType) => void;
  rentVehicle: (vehicle: VehicleType) => void;
  lang: any;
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
  testVehicle,
  sellVehicle,
  rentVehicle,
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
    return true;
  });
  return (
    <Card withBorder radius="md" className={classes.card}>
      <Card.Section className={classes.section}>
        <Badge
          variant="outline"
          color="gray.5"
          style={{ flexShrink: 0, cursor: "pointer" }}
          onClick={() => {
            fetchNui("av_dealership", "copy", data.plate);
          }}
        >
          {data.plate}
        </Badge>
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
