import { ScrollArea, Accordion, Group, Text, Badge, Flex } from "@mantine/core";
import { RentalType } from "../../types/types";
import { FlexColumn } from "./FlexColumn";
import classes from "./style.module.css";

interface Properties {
  data: RentalType[];
  lang: any;
}

export const Rented = ({ data, lang }: Properties) => {
  if (!data.length) {
    return (
      <Text c="dimmed" p="xl" ta="center">
        {lang.no_rented}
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
                  <Text fz="sm" c="white">
                    {contract.vehicle}
                  </Text>
                  <Badge size="sm" variant="transparent" c="teal.4">
                    {contract.plates}
                  </Badge>
                </Group>
                <Flex direction="column" ml="auto" mr="xs">
                  <Text fz="xs" c="gray.1" fw={500}>
                    {contract.expires}
                  </Text>
                  <Text fz="xs" c="dimmed">
                    {lang.return_date || "Return Date"}
                  </Text>
                </Flex>
              </Group>
            </Accordion.Control>
            <Accordion.Panel>
              <Group grow>
                <FlexColumn
                  label={lang.seller || "Seller"}
                  value={contract.sellerName}
                />
                <FlexColumn
                  label={lang.days_rented || "Days Rented"}
                  value={contract.days}
                />
                <FlexColumn
                  label={lang.paid}
                  value={`${lang.money_symbol}${Number(
                    contract.paid
                  ).toLocaleString("en-US")}`}
                />
                <FlexColumn
                  label={lang.preowned || "Pre Owned"}
                  value={
                    contract.preowned ? lang.yes || "Yes" : lang.no || "No"
                  }
                />
              </Group>
            </Accordion.Panel>
          </Accordion.Item>
        ))}
      </Accordion>
    </ScrollArea>
  );
};
