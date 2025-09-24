import { useState } from "react";
import App from "./App";
import { useNuiEvent } from "./hooks/useNuiEvents";

const AppWrapper = () => {
  const [key, setKey] = useState(0);

  useNuiEvent("reload", () => {
    setKey((prev) => prev + 1);
  });

  return <App key={key} />;
};

export default AppWrapper;
