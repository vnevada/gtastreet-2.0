import { Card, Image, Text, Group, Badge, Center, Button } from "@mantine/core";
import { Timer } from "../../../../hooks/Timer";
import {
  IconSortDescendingLetters,
  IconGauge,
  IconReceipt2,
  IconUsers,
  IconClockHour3,
} from "@tabler/icons-react";
import classes from "./style.module.css";

export function FeaturesCard({ data, handleBid, dealership, lang }: any) {
  const mockdata = [
    {
      label: lang.passengers,
      field: "seats",
      icon: IconUsers,
      source: "extraData",
    },
    {
      label: lang.speed_unit,
      field: "speed",
      icon: IconGauge,
      source: "extraData",
    },
    {
      label: lang.base_price,
      field: "basePrice",
      icon: IconReceipt2,
      source: "extraData",
      format: "currency",
    },
    {
      label: lang.class,
      field: "class",
      icon: IconSortDescendingLetters,
      source: "extraData",
    },
  ];
  const features = mockdata.map((feature, index) => {
    const value = data?.[feature.source]?.[feature.field];
    let displayValue: string | number = "N/A";
    if (value !== undefined && value !== null) {
      if (feature.format === "currency" && typeof value === "number") {
        displayValue = `$${value.toLocaleString("en-US")}`;
      } else {
        displayValue = value;
      }
    }
    return (
      <Center key={feature.label} ml={index % 2 === 0 ? "0" : "auto"}>
        <feature.icon size="1rem" className={classes.icon} stroke={1.5} />
        <Text c="gray.2" size="xs">
          {`${displayValue} ${feature.label}`}
        </Text>
      </Center>
    );
  });
  const imageSrc = data.extraData.image
    ? data.extraData.image
    : data.extraData.photo
    ? data.extraData.photo
    : `https://docs.fivem.net/vehicles/${data.model}.webp`;
  return (
    <>
      <Card withBorder radius="md" className={classes.card}>
        <Card.Section>
          <Group gap={3} p="xs">
            <IconClockHour3
              style={{ width: "13px", height: "13px", marginTop: "2px" }}
            />
            <Text c="dark.2" fw={500} fz="sm">
              <Timer deadline={data.seconds} expired={lang.ending} />
            </Text>
          </Group>
        </Card.Section>
        <Card.Section className={classes.imageSection}>
          <Image
            src={imageSrc}
            alt={data.name}
            h={75}
            p={5}
            fallbackSrc="./vehicle_default.png"
            fit="scale-down"
          />
        </Card.Section>

        <Group justify="space-between" wrap="nowrap">
          <div style={{ maxWidth: "65%", overflow: "hidden" }}>
            <Text
              c="gray.2"
              fw={500}
              style={{
                whiteSpace: "nowrap",
                overflow: "hidden",
                textOverflow: "ellipsis",
              }}
            >
              {data.label || lang.available_slot}
            </Text>
          </div>
          {data.category && (
            <Badge variant="outline" color="cyan.6" style={{ flexShrink: 0 }}>
              {data.category}
            </Badge>
          )}
        </Group>

        <Card.Section className={classes.section} mt="xs">
          <Text fz="xs" c="dimmed" className={classes.label}>
            {lang.vehicle_info}
          </Text>

          <Group gap="sm" mt="md">
            {features}
          </Group>
        </Card.Section>
        <Card.Section className={classes.section}>
          <Group gap={5}>
            <div style={{ width: "50%" }}>
              <Text
                c="gray.2"
                fz="md"
                fw={700}
                style={{ lineHeight: 1 }}
                truncate
              >
                {`$${data?.currentBid?.toLocaleString("en-US")}`}
              </Text>
              <Text
                fz="sm"
                c="dimmed"
                fw={500}
                style={{ lineHeight: 1 }}
                mt={3}
              >
                {lang.current_bid}
              </Text>
            </div>
            <Button
              radius="sm"
              style={{ flex: 1 }}
              color="teal"
              onClick={() => {
                handleBid(data);
              }}
              disabled={
                !data.extraData?.dealerships?.includes(dealership) ||
                !data.canBid
              }
            >
              {lang.buttons.place_bid}
            </Button>
          </Group>
        </Card.Section>
      </Card>
    </>
  );
}
