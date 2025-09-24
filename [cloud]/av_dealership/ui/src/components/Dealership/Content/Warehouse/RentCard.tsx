import {
  Modal,
  Text,
  Button,
  Grid,
  TextInput,
  NumberInput,
  ActionIcon,
  Group,
} from "@mantine/core";
import { IconUserPlus } from "@tabler/icons-react";
import { VehicleType } from "../../../../types/types";
import { useRecoilValue } from "recoil";
import { DealerInfo, Lang } from "../../../../recoil/atoms";
import { useState } from "react";
import { fetchNui } from "../../../../hooks/useNuiEvents";
import global from "../../../global.module.css";

interface RentType {
  percentage: number;
  maxDays: number;
}

interface Properties {
  vehicle: VehicleType;
  showModal: (state: boolean) => void;
  conditions: RentType;
  isPreowned?: boolean;
}

export const RentCard = ({
  vehicle,
  showModal,
  conditions,
  isPreowned,
}: Properties) => {
  const lang: any = useRecoilValue(Lang);
  const { name } = useRecoilValue(DealerInfo);
  const [contract, setContract] = useState({
    model: vehicle.model,
    price: Math.ceil((vehicle.basePrice * conditions.percentage) / 100),
    days: 1,
    playerId: 1,
    preOwned: isPreowned,
    plates: vehicle?.mods?.plate,
    phone: "",
  });
  const handleClosest = async () => {
    const resp = await fetchNui("av_dealership", "closestPlayer");
    if (resp) {
      setContract({ ...contract, playerId: resp });
    }
  };
  const handleFields = (field: string, value: string | number) => {
    setContract({ ...contract, [field]: value });
  };
  const handleBill = () => {
    fetchNui("av_dealership", "rentVehicle", { dealership: name, contract });
    showModal(false);
  };
  return (
    <Modal
      classNames={global}
      opened
      centered
      title={<Text c="white">Rent Vehicle</Text>}
      size={450}
      onClose={() => {
        showModal(false);
      }}
    >
      <Text fz="13px" c="dimmed">
        {lang.contract_warning}
      </Text>
      <Grid grow mt="md" gutter="sm">
        <Grid.Col span={6}>
          <TextInput
            value={vehicle?.label}
            label={lang.vehicle_model}
            classNames={{ input: global.input }}
            disabled
          />
        </Grid.Col>
        <Grid.Col span={6}>
          <TextInput
            classNames={{ input: global.input }}
            value={`${lang.money_symbol} ${vehicle?.basePrice.toLocaleString(
              "en-US"
            )}`}
            label={lang.base_price}
            disabled
          />
        </Grid.Col>
        <Grid.Col span={6}>
          <NumberInput
            classNames={{ input: global.input }}
            label={lang.player_id}
            allowDecimal={false}
            allowLeadingZeros={false}
            allowNegative={false}
            min={1}
            max={99999}
            onChange={(e) => {
              handleFields("playerId", e);
            }}
            leftSection={
              <ActionIcon
                size="xs"
                variant="transparent"
                color="gray"
                onClick={() => {
                  handleClosest();
                }}
              >
                <IconUserPlus stroke={1.5} style={{ height: "14px" }} />
              </ActionIcon>
            }
          />
        </Grid.Col>
        <Grid.Col span={6}>
          <TextInput
            classNames={{ input: global.input }}
            label={lang.customer_phone}
            maxLength={20}
            value={contract.phone}
            onChange={(e) => {
              const cleaned = e.currentTarget.value.replace(/[^0-9]/g, "");
              handleFields("phone", cleaned);
            }}
          />
        </Grid.Col>
        <Grid.Col span={6}>
          <NumberInput
            classNames={{ input: global.input }}
            label={lang.days_to_rent}
            placeholder={`(max. ${conditions.maxDays})`}
            allowDecimal={false}
            allowLeadingZeros={false}
            allowNegative={false}
            value={contract.days}
            min={1}
            max={conditions.maxDays}
            onChange={(e) => {
              if (!e) return;
              handleFields("days", e);
            }}
          />
        </Grid.Col>
        <Grid.Col span={6}>
          <NumberInput
            classNames={{ input: global.input }}
            label={lang.price}
            value={contract.price}
            thousandSeparator
            prefix={lang.money_symbol}
            valueIsNumericString
            allowDecimal={false}
            allowLeadingZeros={false}
            allowNegative={false}
            min={Math.ceil((vehicle.basePrice * conditions.percentage) / 100)}
            max={vehicle.basePrice}
            onChange={(e) => {
              if (!e) return;
              handleFields("price", e);
            }}
          />
        </Grid.Col>
      </Grid>
      <Group grow mt="lg">
        <Button color="teal" onClick={handleBill}>
          {lang.buttons.send_bill}
        </Button>
      </Group>
    </Modal>
  );
};
