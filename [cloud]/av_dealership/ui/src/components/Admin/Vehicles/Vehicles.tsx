import { useEffect, useRef, useState } from "react";
import { Group, Button, ScrollArea, TextInput, Text, Box } from "@mantine/core";
import { useViewportSize } from "@mantine/hooks";
import { fetchNui, useNuiEvent } from "../../../hooks/useNuiEvents";
import { useRecoilState, useRecoilValue } from "recoil";
import { ImportState, Lang } from "../../../recoil/atoms";
import classes from "./style.module.css";
import global from "../../global.module.css";

const getPrefixColor = (prefix: string) => {
  switch (prefix) {
    case "[LOADING]":
      return "yellow";
    case "[INFO]":
      return "blue";
    case "[SUCCESS]":
      return "green";
    case "[ERROR]":
      return "red";
    case "[READY]":
      return "teal";
    default:
      return "white";
  }
};

const Vehicles = () => {
  const lang: any = useRecoilValue(Lang);
  const [importing, setImporting] = useRecoilState(ImportState);
  const [model, setModel] = useState("");
  const { height } = useViewportSize();
  const viewport = useRef<HTMLDivElement>(null);
  const [isUserScrolling, setIsUserScrolling] = useState(false); // Nuevo estado

  const scrollToBottom = () => {
    if (!isUserScrolling && viewport.current) {
      viewport.current.scrollTo({
        top: viewport.current.scrollHeight,
        behavior: "smooth",
      });
    }
  };

  useNuiEvent("setImporting", (state: boolean) => {
    setImporting({ ...importing, state });
  });

  useNuiEvent("setMessage", (data: string) => {
    setImporting({ ...importing, messages: [...importing.messages, data] });
  });

  useEffect(() => {
    const handleScroll = () => {
      if (!viewport.current) return;

      const { scrollTop, scrollHeight, clientHeight } = viewport.current;
      const atBottom = scrollHeight - scrollTop <= clientHeight + 10; // margen de 10px

      setIsUserScrolling(!atBottom);
    };

    const current = viewport.current;
    if (current) {
      current.addEventListener("scroll", handleScroll);
    }

    return () => {
      if (current) {
        current.removeEventListener("scroll", handleScroll);
      }
    };
  }, []);

  useEffect(() => {
    scrollToBottom();
  }, [importing.messages]);

  const importVehicle = async () => {
    setImporting({ ...importing, state: true });
    fetchNui("av_dealership", "import", model);
  };

  const importAll = async () => {
    setImporting({ ...importing, state: true });
    fetchNui("av_dealership", "importAll");
  };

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
          {lang.import_vehicles}
        </Text>
        <Group ml="auto">
          <TextInput
            size="xs"
            classNames={global}
            placeholder={lang.model_name}
            disabled={importing.state}
            onChange={(e) => {
              setModel(e.target.value);
            }}
          />
          <Button
            disabled={importing.state || model.length == 0}
            size="xs"
            onClick={importVehicle}
          >
            {lang.buttons.import_vehicle}
          </Button>
          <Button
            size="xs"
            variant="subtle"
            color={importing.state ? "red" : "teal"}
            onClick={() => {
              if (!importing.state) {
                importAll();
              } else {
                fetchNui("av_dealership", "cancelImport");
                setImporting({ ...importing, state: false });
              }
            }}
          >
            {importing.state
              ? lang.buttons.cancel_process
              : lang.buttons.import_all}
          </Button>
        </Group>
      </Group>
      <ScrollArea
        classNames={global}
        offsetScrollbars
        h={height > 900 ? `calc(90%)` : `calc(85%)`}
        type="hover"
        scrollbars="y"
        scrollbarSize={6}
        mt="md"
        viewportRef={viewport}
        bg="rgba(32,33,36,0.55)"
        p="sm"
        style={{
          borderRadius: "6px",
          border: "solid 1px rgba(255,255,255,0.1)",
        }}
      >
        {importing.messages.map((msg, idx) => {
          const match = msg.match(/^(\[[A-Z]+\])\s(.*)$/);
          const prefix = match ? match[1] : "";
          const content = match ? match[2] : msg;
          return (
            <Text key={idx} c="white" size="sm">
              <Text span c={getPrefixColor(prefix)}>
                {prefix}
              </Text>{" "}
              {content}
            </Text>
          );
        })}
        <Box className={classes.button}>
          <Button
            variant="subtle"
            color="red"
            onClick={() => {
              setImporting({ ...importing, messages: [] });
            }}
          >
            {lang.buttons.clear_console}
          </Button>
        </Box>
      </ScrollArea>
    </>
  );
};

export default Vehicles;
