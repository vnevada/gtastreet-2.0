import { Progress, Box, Text, Group, Stack } from "@mantine/core";
import classes from "./style.module.css";

export const StatsBar = ({ info }: any) => {
  return (
    <Stack gap="xs">
      {Object.keys(info).map((field: any, index: number) => (
        <Box key={index}>
          <Group grow w={"100%"}>
            <Text fz={"lg"} fs={"italic"} className={classes.field} c="gray.3">
              {info[field].name}
            </Text>
            <Text
              fz={"lg"}
              ta={"right"}
              fs={"italic"}
              c="gray.3"
              className={classes.field}
            >{`${Math.round((info[field].value / 100) * 100)} / 10`}</Text>
          </Group>
          <Progress
            color="cyan.3"
            size="xs"
            value={Math.round((info[field].value / 10) * 100)}
            styles={{
              root: {
                backgroundColor: "rgba(255,255,255,0.1)",
              },
            }}
          />
        </Box>
      ))}
    </Stack>
  );
};
