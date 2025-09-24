import { useState, useEffect } from "react";
import {
  Box,
  Group,
  Text,
  Grid,
  TextInput,
  Button,
  Card,
  ScrollArea,
} from "@mantine/core";
import { Loading } from "../../../Loading";
import { fetchNui, isEnvBrowser } from "../../../../hooks/useNuiEvents";
import { useRecoilValue } from "recoil";
import { DealerInfo, Lang } from "../../../../recoil/atoms";
import { ApiLogs } from "../../../../api/settings";
import { IconBrandDiscord } from "@tabler/icons-react";
import { LogsType } from "./types";
import { useViewportSize } from "@mantine/hooks";
import classes from "./style.module.css";
import global from "../../../global.module.css";

const Settings = () => {
  const lang: any = useRecoilValue(Lang);
  const { name } = useRecoilValue(DealerInfo);
  const [logs, setLogs] = useState<LogsType[]>([]);
  const [loaded, setLoaded] = useState(false);
  const icon = <IconBrandDiscord style={{ width: "16px", height: "16px" }} />;
  const { height } = useViewportSize();

  const handleUpdate = (value: string, input: string) => {
    setLogs((prevLogs) =>
      prevLogs.map((log) =>
        log.value === value ? { ...log, webhook: input } : log
      )
    );
  };
  const handleSave = (value: string) => {
    const field: any = logs.find((log) => log.value === value);
    if (field) {
      fetchNui("av_dealership", "saveWebhook", {
        name,
        index: field.value,
        webhook: field.webhook,
      });
    }
  };
  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui("av_dealership", "getLogs", name);
      if (resp) {
        setLogs(resp);
      } else {
        if (isEnvBrowser()) setLogs(ApiLogs);
      }
      setTimeout(() => {
        setLoaded(true);
      }, 200);
    };
    fetchData();
  }, []);

  if (!loaded) return <Loading />;
  return (
    <>
      <Group
        bg="#202124"
        p="sm"
        style={{
          borderRadius: "6px",
          border: "solid 1px rgba(255,255,255,0.1)",
        }}
      >
        <Text fz="lg" c="white" fw={500} lts={1}>
          {lang.settings_title}
        </Text>
      </Group>
      <ScrollArea
        classNames={global}
        offsetScrollbars
        h={height > 900 ? `calc(90%)` : `calc(85%)`}
        type="hover"
        scrollbars="y"
        scrollbarSize={6}
        mt="md"
      >
        <Grid>
          {logs.map((log: any) => (
            <Grid.Col key={log.value} span={{ base: 4, sm: 6, lg: 3 }}>
              <Card className={classes.card} mah={230}>
                <Text>{log.label}</Text>
                <Box h={60} style={{ overflow: "auto", overflowX: "hidden" }}>
                  <Text fz={"xs"} c="dimmed">
                    {log.description}
                  </Text>
                </Box>
                <TextInput
                  classNames={global}
                  leftSectionPointerEvents="none"
                  leftSection={icon}
                  label={<Text fz="xs">{lang.webhook}</Text>}
                  placeholder={lang.webhookplaceholder}
                  value={log.webhook ? log.webhook : null}
                  onChange={(e) => {
                    handleUpdate(log.value, e.target.value);
                  }}
                  size="xs"
                />
                <Button
                  display="block"
                  ml={"auto"}
                  mr={"auto"}
                  mt="xs"
                  size="xs"
                  variant="filled"
                  w={"100%"}
                  ta="center"
                  color="teal"
                  onClick={() => {
                    handleSave(log.value);
                  }}
                >
                  {lang.buttons.save}
                </Button>
              </Card>
            </Grid.Col>
          ))}
        </Grid>
      </ScrollArea>
    </>
  );
};

export default Settings;
