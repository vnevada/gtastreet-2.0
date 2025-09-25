import { isEnvBrowser } from "./useNuiEvents";

declare global {
  interface Window {
    invokeNative: (eventName: string, ...args: any[]) => void;
  }
}

export const openURL = (url: string): void => {
  if (isEnvBrowser()) {
    window.open(url, "_blank");
  } else {
    window.invokeNative("openUrl", url);
  }
};
