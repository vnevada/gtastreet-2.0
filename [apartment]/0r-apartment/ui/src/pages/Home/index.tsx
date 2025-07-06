import classNames from "classnames";
import useData from "../../hooks/useData";
import { AppTypes } from "../../types/BasicTypes";
import { Panel } from "../../components/Panel";
import BoilerPlate from "../../components/AppBoilerPlate";
import Short_Custom from "../../components/Apps/ShortCut/Custom";
import Short_Apartment from "../../components/Apps/ShortCut/Apartment";
import "./index.sass";
import Exe_Apartment from "../../components/Apps/Exe/Apartment";
import { useEffect } from "react";
import { useVisibility } from "../../hooks/useVisibility";
import { fetchNui } from "../../utils/fetchNui";

export const Home: React.FC = () => {
  const { visible, setVisible } = useVisibility();
  const { runningApp, Apps } = useData();

  useEffect(() => {
    if (!visible) return;
    const keyHandler = (e: KeyboardEvent) => {
      if (["Escape"].includes(e.code)) {
        fetchNui("nui:hideFrame", true, true);
        setVisible(false);
      }
    };
    window.addEventListener("keydown", keyHandler);
    return () => window.removeEventListener("keydown", keyHandler);
  }, [visible, setVisible]);

  const renderComponent = (key: AppTypes) => {
    switch (key) {
      case "app_apartment":
        return <Short_Apartment key={key} />;
      default:
        return <Short_Custom app={key} key={key} />;
    }
  };

  const renderExe = (app: AppTypes) => {
    switch (app) {
      case "app_apartment":
        return <Exe_Apartment />;
      default:
        return null;
    }
  };

  return (
    <Panel>
      <div className="w-full h-full">
        {!runningApp && (
          <div className="w-full h-full relative p-4 mt-6 ml-6 flex gap-8">
            {Object.values(Apps).map((key) => renderComponent(key as AppTypes))}
          </div>
        )}
        {runningApp && (
          <div
            id="app-container"
            className={classNames(
              "absolute top-0 left-0 w-full h-full fadeInScaleUp transition-[padding] p-4",
              {
                hidden: !runningApp,
              }
            )}
          >
            <div className="w-full h-full">
              <BoilerPlate>{renderExe(runningApp)}</BoilerPlate>
            </div>
          </div>
        )}
      </div>
    </Panel>
  );
};
