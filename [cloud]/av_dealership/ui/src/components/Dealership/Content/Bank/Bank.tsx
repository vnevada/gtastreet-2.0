import { useEffect, useState } from "react";
import { fetchNui, isEnvBrowser } from "../../../../hooks/useNuiEvents";
import { useRecoilState, useRecoilValue } from "recoil";
import { DealerInfo, Lang } from "../../../../recoil/atoms";
import { Loading } from "../../../Loading";
import { Header } from "./Header/Header";
import { Transactions } from "./Transactions/Transactions";
import { ApiBankLogs } from "../../../../api/bank";
import { ModalType } from "../../../../types/types";
import { ModalMenu } from "../../ModalMenu/ModalMenu";

const Bank = () => {
  const lang: any = useRecoilValue(Lang);
  const [dealer, setDealer] = useRecoilState(DealerInfo);
  const { name, funds, monthlyRevenue } = dealer;
  const [loaded, setLoaded] = useState(false);
  const [transactions, setTransactions] = useState<any[]>(
    isEnvBrowser() ? ApiBankLogs : []
  );
  const [modal, setModal] = useState<ModalType>({
    state: false,
    info: {
      title: "",
      options: [],
    },
  });
  const handleFunds = (type: string) => {
    setModal({
      state: true,
      info: {
        title: type == "add" ? lang.add_funds : lang.remove_funds,
        options: [
          {
            name: "amount",
            type: "number",
            description: type == "add" ? lang.amount_add : lang.amount_remove,
            zero: false,
            negative: false,
            decimal: false,
            isMoney: true,
            min: 0,
          },
        ],
        extraData: { event: "managefunds", name, type },
        button: lang.buttons.confirm,
      },
    });
  };
  const modalCallback = async (data?: any) => {
    if (!data) {
      setModal({ ...modal, state: false });
      return;
    }
    setModal({ ...modal, state: false });
    const { extraData } = data;
    const resp = await fetchNui("av_dealership", extraData.event, data);
    if (!resp) return;
    setDealer({ ...dealer, funds: resp.funds });
    setTransactions(resp.transactions);
  };
  useEffect(() => {
    const fetchData = async () => {
      const resp = await fetchNui("av_dealership", "getBank", name);
      if (resp) {
        setTransactions(resp);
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
      {modal.state && <ModalMenu data={modal} callback={modalCallback} />}
      <Header
        lang={lang}
        funds={funds}
        revenue={monthlyRevenue}
        handleFunds={handleFunds}
      />
      <Transactions myLogs={transactions} />
    </>
  );
};

export default Bank;
