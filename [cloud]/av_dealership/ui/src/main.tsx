import { StrictMode } from "react";
import { createRoot } from "react-dom/client";
import { RecoilRoot } from "recoil";
import "./index.css";
import AppWrapper from "./AppWrapper";

createRoot(document.getElementById("root")!).render(
  <StrictMode>
    <RecoilRoot>
      <AppWrapper />
    </RecoilRoot>
  </StrictMode>
);
