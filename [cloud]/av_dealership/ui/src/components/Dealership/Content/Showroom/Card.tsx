import {
  Card,
  Image,
  Text,
  Group,
  Badge,
  Select,
  ColorSwatch,
  Popover,
  Tooltip,
  ColorPicker,
  Center,
  NumberInput,
  ActionIcon,
} from "@mantine/core";
import {
  IconSortDescendingLetters,
  IconGauge,
  IconReceipt2,
  IconUsers,
  IconDeviceFloppy,
} from "@tabler/icons-react";
import classes from "./style.module.css";
import global from "../../../global.module.css";
import { SlotType } from "./types";
import { SelectType } from "../../../../types/types";
import { useState } from "react";
import { rgbToString } from "../../../../hooks/useRgb";

interface Properties {
  data: SlotType;
  handleColor: (identifier: string, color: string, save: boolean) => void;
  handleSlot: (identifier: string, model: string | null) => void;
  handlePrice: (identifier: string, price: number | undefined) => void;
  lang: any;
  allVehicles: SelectType[];
}

const featureIcons = {
  seats: IconUsers,
  speed: IconGauge,
  basePrice: IconReceipt2,
  class: IconSortDescendingLetters,
};

export function FeaturesCard({
  data,
  handleColor,
  handleSlot,
  lang,
  allVehicles,
  handlePrice,
}: Properties) {
  const [tempColor, setTempColor] = useState(rgbToString(data.color));
  const [price, setPrice] = useState<number | undefined>(data.price);
  const displayFeature = (
    field: keyof typeof featureIcons,
    label: string,
    align: boolean
  ) => {
    const Icon = featureIcons[field];
    const value = data.info?.[field];

    const formattedValue =
      field === "basePrice" && typeof value === "number"
        ? `${lang.money_symbol}${value.toLocaleString("en-US")} ${label}`
        : value
        ? `${value} ${label}`
        : `N/A ${label}`;

    return (
      <Center key={label} ml={align ? "0" : "auto"}>
        <Icon size="1.05rem" className={classes.icon} stroke={1.5} />
        <Text c="gray.2" size="xs">
          {formattedValue}
        </Text>
      </Center>
    );
  };

  const imageSrc = data.image
    ? data.image
    : data.photo
    ? data.photo
    : `https://docs.fivem.net/vehicles/${data.model}.webp`;

  return (
    <Card withBorder radius="md" className={classes.card} bg={"#202124"}>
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

      <Group justify="space-between">
        <div style={{ maxWidth: "65%" }}>
          <Text c="gray.2" fw={500} truncate>
            {data.label || lang.available_slot}
          </Text>
        </div>
        {data.category && (
          <Badge variant="outline" color="cyan.6">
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
        <Group>
          <Select
            classNames={global}
            data={allVehicles}
            searchable
            size="xs"
            placeholder={lang.model}
            defaultValue={data.model}
            allowDeselect
            onChange={(e) => handleSlot(data.identifier, e)}
            maw={170}
          />
          <Popover
            position="top-start"
            withArrow
            shadow="md"
            onClose={() => {
              handleColor(data.identifier, tempColor, true);
            }}
          >
            <Popover.Target>
              <Tooltip
                label={lang.vehicle_color}
                position="right"
                color="dark.5"
              >
                <ColorSwatch
                  color={tempColor}
                  withShadow={false}
                  style={{
                    border: "solid 2px rgba(255,255,255,1)",
                    cursor: "pointer",
                  }}
                  maw={10}
                />
              </Tooltip>
            </Popover.Target>
            <Popover.Dropdown>
              <ColorPicker
                format="rgb"
                value={tempColor}
                onChange={(e) => {
                  setTempColor(e);
                }}
              />
            </Popover.Dropdown>
          </Popover>
        </Group>
        <NumberInput
          classNames={global}
          value={data.price ?? undefined}
          placeholder={lang.display_price}
          size="xs"
          mt="xs"
          prefix={lang.money_symbol}
          min={1}
          max={999999999999999}
          thousandSeparator
          allowDecimal={false}
          allowLeadingZeros={false}
          allowNegative={false}
          onChange={(e) => {
            setPrice(Number(e));
          }}
          rightSection={
            <Tooltip
              label={lang.buttons.save_price}
              color="dark.5"
              position="top-start"
            >
              <ActionIcon
                size="xs"
                variant="transparent"
                c="dimmed"
                mr="md"
                onClick={() => {
                  handlePrice(data.identifier, price);
                }}
              >
                <IconDeviceFloppy className={classes.iconSave} />
              </ActionIcon>
            </Tooltip>
          }
        />
      </Card.Section>
    </Card>
  );
}
