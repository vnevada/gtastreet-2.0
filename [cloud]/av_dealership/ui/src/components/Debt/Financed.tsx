import {
  Accordion,
  Group,
  Text,
  Badge,
  Button,
  ScrollArea,
  Flex,
} from "@mantine/core";
import { FinancingType } from "../../types/types";
import { FlexColumn } from "./FlexColumn";
import classes from "./style.module.css";

interface Properties {
  lang: any;
  data: FinancingType[];
  handlePayment: (plates: string, isFull: boolean) => void;
}

export const Financed = ({ lang, data, handlePayment }: Properties) => {
  if (!data.length) {
    return (
      <Text c="dimmed" p="xl" ta="center">
        {lang.no_financed}
      </Text>
    );
  }

  return (
    <ScrollArea
      offsetScrollbars
      h={515}
      type="hover"
      scrollbars="y"
      scrollbarSize={3}
      mt="sm"
    >
      <Accordion classNames={classes} variant="contained">
        {data.map((contract) => (
          <Accordion.Item value={contract.plates} key={contract.plates}>
            <Accordion.Control>
              <Group>
                <Group>
                  <Text fz="sm" c="white" fw={500}>
                    {contract.vehicle}
                  </Text>
                  <Badge size="sm" variant="transparent" c="teal.4">
                    {contract.plates}
                  </Badge>
                </Group>
                <Flex direction="column" ml="auto" mr="xs">
                  <Text fz="xs" c="gray.1" fw={500}>
                    {contract.lastPayment}
                  </Text>
                  <Text fz="xs" c="dimmed">
                    {lang.last_payment}
                  </Text>
                </Flex>
              </Group>
            </Accordion.Control>
            <Accordion.Panel>
              <Group grow>
                <FlexColumn
                  value={`${
                    lang.money_symbol
                  }${contract.totalPrice.toLocaleString("en-US")}`}
                  label={lang.total_price}
                />
                <FlexColumn
                  value={`${lang.money_symbol}${Number(
                    contract.paid
                  ).toLocaleString("en-US")}`}
                  label={lang.paid}
                />
                <FlexColumn
                  value={`${lang.money_symbol}${Number(
                    contract.totalPrice - contract.paid
                  ).toLocaleString("en-US")}`}
                  label={lang.remaining}
                />
                <FlexColumn
                  value={`${contract.days} / ${contract.payments}`}
                  label={lang.payments}
                />
                <FlexColumn
                  value={contract.status}
                  label={lang.status}
                  color={contract.color}
                />
                <Flex direction="column" gap="xs" ml="auto">
                  <Button
                    size="xs"
                    color="teal"
                    onClick={() => handlePayment(contract.plates, false)}
                  >
                    {lang.buttons.make_payment}
                  </Button>
                  <Button
                    size="xs"
                    color="cyan"
                    onClick={() => handlePayment(contract.plates, true)}
                  >
                    {lang.buttons.pay_full}
                  </Button>
                </Flex>
              </Group>
            </Accordion.Panel>
          </Accordion.Item>
        ))}
      </Accordion>
    </ScrollArea>
  );
};
