import {
  Modal,
  Text,
  Grid,
  TextInput,
  Select,
  MultiSelect,
  NumberInput,
  Group,
  Button,
  Checkbox,
  Image,
} from "@mantine/core";
import global from "../../global.module.css";
import { useRecoilValue } from "recoil";
import { Lang } from "../../../recoil/atoms";
import { useEffect, useState } from "react";
import { Loading } from "../../Loading";

export const ModalCard = ({ data, callback, categories, dealerships }: any) => {
  const lang: any = useRecoilValue(Lang);
  const [loaded, setLoaded] = useState(false);
  const [fieldsValues, setFieldsValues] = useState<any>([]);
  const handleFields = (field: string, value: any) => {
    const newValue = { ...fieldsValues, [field]: value };
    setFieldsValues(newValue);
  };
  useEffect(() => {
    if (data.info?.extraData) {
      const newValue = {
        ...fieldsValues,
        ["event"]: data.info?.extraData?.event,
        ["warehouse"]: data?.info?.extraData?.vehicle?.warehouse ?? false,
        ["auction"]: data?.info?.extraData?.vehicle?.auction ?? false,
        ["basePrice"]: data?.info?.extraData?.vehicle?.basePrice ?? undefined,
        ["category"]: data?.info?.extraData?.vehicle?.category ?? undefined,
        ["dealerships"]:
          data?.info?.extraData?.vehicle?.dealerships ?? undefined,
        ["image"]: data?.info?.extraData?.vehicle?.image
          ? data?.info?.extraData?.vehicle?.image
          : data?.info?.extraData?.vehicle?.photo ?? undefined,
        ["model"]: data?.info?.extraData?.vehicle?.model ?? undefined,
        ["label"]: data?.info?.extraData?.vehicle?.label ?? undefined,
        ["vehicles"]: data.info?.extraData?.vehicles || [],
      };

      setFieldsValues(newValue);
      setLoaded(true);
    }
  }, [data]);
  return (
    <>
      <Modal
        classNames={global}
        opened
        centered
        title={<Text c="white">{data.info.title}</Text>}
        size={450}
        onClose={() => {
          callback(false);
        }}
      >
        {loaded ? (
          <>
            <Grid mt="sm" gutter="sm">
              {fieldsValues?.model && (
                <Grid.Col>
                  <Image
                    src={
                      fieldsValues.image
                        ? fieldsValues.image
                        : fieldsValues.photo
                        ? fieldsValues.photo
                        : `https://docs.fivem.net/vehicles/${fieldsValues.model}.webp`
                    }
                    h={75}
                    fallbackSrc="./vehicle_default.png"
                    fit="scale-down"
                  />
                </Grid.Col>
              )}
              {fieldsValues?.label && (
                <Grid.Col span={6}>
                  <TextInput
                    classNames={global}
                    label={lang.label}
                    value={fieldsValues?.label ?? null}
                    disabled
                  />
                </Grid.Col>
              )}

              <Grid.Col span={6}>
                <NumberInput
                  classNames={global}
                  label={lang.base_price}
                  allowDecimal={false}
                  allowLeadingZeros={false}
                  allowNegative={false}
                  min={1}
                  max={999999999999999}
                  value={fieldsValues?.basePrice ?? undefined}
                  prefix={lang.money_symbol}
                  thousandSeparator
                  onChange={(e) => {
                    handleFields("basePrice", e);
                  }}
                />
              </Grid.Col>

              <Grid.Col span={6}>
                <Select
                  classNames={global}
                  label={lang.category}
                  data={categories}
                  defaultValue={fieldsValues?.category ?? undefined}
                  onChange={(e) => {
                    handleFields("category", e);
                  }}
                  searchable
                />
              </Grid.Col>
              {fieldsValues?.model && (
                <Grid.Col span={6}>
                  <TextInput
                    classNames={global}
                    label={lang.image}
                    defaultValue={
                      fieldsValues?.image
                        ? fieldsValues?.image
                        : fieldsValues?.photo
                        ? fieldsValues?.photo
                        : undefined
                    }
                    onChange={(e) => {
                      handleFields("image", e.target.value);
                    }}
                  />
                </Grid.Col>
              )}
              <Grid.Col>
                <MultiSelect
                  searchable
                  classNames={global}
                  data={dealerships}
                  label={lang.dealerships}
                  defaultValue={fieldsValues?.dealerships ?? undefined}
                  onChange={(e) => {
                    handleFields("dealerships", e);
                  }}
                />
              </Grid.Col>
              <Grid.Col span={6} mt="xs">
                <Checkbox
                  classNames={global}
                  color="cyan"
                  size="xs"
                  label={lang.available_auction}
                  defaultChecked={fieldsValues?.auction ?? false}
                  onChange={(e) => {
                    handleFields("auction", e.target.checked);
                  }}
                  styles={{
                    label: {
                      fontSize: "14px",
                    },
                  }}
                />
              </Grid.Col>
              <Grid.Col span={6} mt="xs">
                <Checkbox
                  classNames={global}
                  color="cyan"
                  size="xs"
                  label={lang.available_warehouse}
                  onChange={(e) => {
                    handleFields("warehouse", e.target.checked);
                  }}
                  defaultChecked={fieldsValues?.warehouse ?? false}
                  styles={{
                    label: {
                      fontSize: "14px",
                    },
                  }}
                />
              </Grid.Col>
            </Grid>
            <Group grow mt="lg">
              <Button
                color="teal"
                onClick={() => {
                  callback(fieldsValues);
                }}
              >
                {lang.buttons.save_changes}
              </Button>
            </Group>
          </>
        ) : (
          <Loading />
        )}
      </Modal>
    </>
  );
};
