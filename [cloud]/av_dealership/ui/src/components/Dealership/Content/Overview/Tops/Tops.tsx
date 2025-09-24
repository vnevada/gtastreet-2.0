import { Stack, Card, Flex, Group, Text, Image, Tooltip } from "@mantine/core";
import { useViewportSize } from "@mantine/hooks";
import { useRecoilValue } from "recoil";
import { IconHelpOctagon } from "@tabler/icons-react";
import { DealerInfo, Lang } from "../../../../../recoil/atoms";
import classes from "./style.module.css";
import { formatString } from "../../../../../hooks/formatString";

interface Properties {
  label: string;
  name?: string;
  value: number | string;
  placeholder: string;
  avatar?: string;
}

export const Tops = () => {
  const lang: any = useRecoilValue(Lang);
  const { imported, topVehicle, topEmployee } = useRecoilValue(DealerInfo);

  const cards: Properties[] = [
    {
      label: lang.employee_month,
      name: topEmployee.name ? topEmployee.name : `N/A`,
      value: 0,
      placeholder: formatString(
        lang.employee_month_description,
        String(topEmployee.monthly)
      ),
      avatar: topEmployee?.photo ? topEmployee.photo : "none",
    },
    {
      label: lang.customers_favorite,
      value: topVehicle,
      placeholder: lang.customers_favorite_description,
    },
    {
      label: lang.imports,
      value: imported,
      placeholder: formatString(lang.imports_description, String(imported)),
    },
  ];
  const { width } = useViewportSize();
  const shouldShowImage = width > 1800;
  if (!width) return null;
  return (
    <Stack>
      {cards.map((data, index) => (
        <Card key={index} className={classes.card} h={129}>
          <Group>
            <Text c="white" fw={600}>
              {data.label}
            </Text>
            {data?.avatar && (
              <Tooltip
                multiline
                label={
                  <Text maw={250} fz="xs" c="gray.4">
                    {lang.month_explanation}
                  </Text>
                }
                color="dark.5"
              >
                <IconHelpOctagon
                  style={{ height: "14px", width: "14px", marginLeft: "auto" }}
                />
              </Tooltip>
            )}
          </Group>
          <Group mt="lg">
            {data.avatar && shouldShowImage && (
              <Image
                src={data.avatar}
                w={40}
                fallbackSrc="./user_default.png"
                alt="Employee"
                radius={100}
              />
            )}
            <Flex direction="column" gap={3}>
              <Text c="gray" fw={500}>
                {data.name ? data.name : data.value}
              </Text>
              <Text fz="xs" c="dimmed">
                {data.placeholder}
              </Text>
            </Flex>
          </Group>
        </Card>
      ))}
    </Stack>
  );
};
