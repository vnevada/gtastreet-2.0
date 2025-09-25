import { Modal, Text, Group, Button, Stack } from "@mantine/core";
import { fetchNui } from "../../../../hooks/useNuiEvents";
import modalClasses from "../../../global.module.css";
import classes from "./style.module.css";
import { FinancingType } from "../../../../types/types";

interface Properties {
  contract: FinancingType;
  closeModal: () => void;
  lang: any;
  getVehicleBack: (plates: string, identifier: string) => void;
}

const formatMoney = (amount: number, symbol: string) =>
  `${symbol}${amount.toLocaleString("en-US")}`;

export const Details = ({
  contract,
  closeModal,
  lang,
  getVehicleBack,
}: Properties) => {
  const copyPhone = (phone: string) => {
    fetchNui("av_dealership", "copy", phone);
  };

  const fields = [
    { label: lang.vehicle, value: contract.vehicle },
    { label: lang.plates, value: contract.plates },
    {
      label: lang.total_price,
      value: formatMoney(contract.totalPrice, lang.money_symbol),
    },
    {
      label: lang.paid,
      value: formatMoney(contract.paid, lang.money_symbol),
    },
    {
      label: lang.remaining,
      value: formatMoney(
        contract.totalPrice - contract.paid,
        lang.money_symbol
      ),
    },
    {
      label: lang.last_payment,
      value: contract.lastPayment,
    },
  ];

  return (
    <Modal
      classNames={modalClasses}
      opened
      onClose={closeModal}
      centered
      size={355}
      title={
        <Text c="white" fw={500}>
          {lang.contract_details}
        </Text>
      }
    >
      <Stack gap="sm">
        {fields.map(({ label, value }) => (
          <Group key={label} justify="space-between">
            <Text fz="sm" c="gray.4" fw={500}>
              {label}
            </Text>
            <Text fz="sm" c="gray.4">
              {value}
            </Text>
          </Group>
        ))}

        <Group justify="space-between">
          <Text fz="sm" c="gray.4" fw={500}>
            {lang.status}
          </Text>
          <Text fz="sm" c={contract.color ?? "green"}>
            {contract.status}
          </Text>
        </Group>

        <Group mt="xs">
          {contract.type === "3" && (
            <Button
              className={classes.button}
              size="xs"
              ml="auto"
              variant="subtle"
              onDoubleClick={() =>
                getVehicleBack(contract.plates, contract.identifier)
              }
            >
              {lang.buttons.autoRepossess}
            </Button>
          )}
          <Button
            color="cyan"
            size="xs"
            ml={contract.type !== "3" ? "auto" : undefined}
            onClick={() => copyPhone(contract.phone)}
          >
            {lang.buttons.copy_phone}
          </Button>
        </Group>
      </Stack>
    </Modal>
  );
};
