import { useRecoilValue } from "recoil";
import { SellContractType, VehicleType } from "../../../../types/types";
import { Lang } from "../../../../recoil/atoms";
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
import { useEffect, useState } from "react";
import { fetchNui } from "../../../../hooks/useNuiEvents";
import global from "../../../global.module.css";

interface Properties {
  vehicle: VehicleType;
  showModal: (state: boolean) => void;
  handleBill: (contract: SellContractType) => void;
  isPreowned?: boolean;
}

export const SellCard = ({
  vehicle,
  showModal,
  handleBill,
  isPreowned,
}: Properties) => {
  const lang: any = useRecoilValue(Lang);
  const [maxPayments, setMaxPayments] = useState(12);
  const [contract, setContract] = useState<SellContractType>({
    model: vehicle.model,
    price: vehicle.basePrice,
    payments: 1,
    preOwned: isPreowned,
    plates: vehicle.plate,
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

  useEffect(() => {
    const getPayments = async () => {
      const resp = await fetchNui("av_dealership", "getMaxPayments");
      if (resp) {
        setMaxPayments(resp);
      }
    };
    getPayments();
  }, []);

  return (
    <Modal
      classNames={global}
      opened
      centered
      title={<Text c="white">{lang.sell_vehicle}</Text>}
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
            label="Vehicle Model"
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
            value={contract.playerId}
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
            withAsterisk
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
            label={lang.price}
            value={contract.price}
            thousandSeparator
            prefix={lang.money_symbol}
            valueIsNumericString
            allowDecimal={false}
            allowLeadingZeros={false}
            allowNegative={false}
            min={isPreowned ? 0 : vehicle.basePrice}
            onChange={(e) => {
              if (!e) return;
              handleFields("price", e);
            }}
            withAsterisk
          />
        </Grid.Col>
        <Grid.Col span={6}>
          <NumberInput
            classNames={{ input: global.input }}
            label={lang.payments}
            placeholder={`(max. ${maxPayments})`}
            allowDecimal={false}
            allowLeadingZeros={false}
            allowNegative={false}
            min={1}
            max={maxPayments}
            maxLength={2}
            onChange={(e) => {
              if (!e) return;
              handleFields("payments", e);
            }}
          />
        </Grid.Col>
        <Grid.Col>
          <TextInput
            classNames={{ input: global.input }}
            value={`${lang.money_symbol}${Math.floor(
              contract.price / contract.payments
            ).toLocaleString("en-US")}`}
            label={contract.payments > 1 ? lang.down_payment : lang.due_now}
            disabled
          />
        </Grid.Col>
      </Grid>
      <Group grow mt="lg">
        <Button
          color="teal"
          onClick={() => {
            handleBill(contract);
          }}
        >
          {lang.buttons.send_bill}
        </Button>
      </Group>
    </Modal>
  );
};
