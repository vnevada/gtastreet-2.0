import plugin from "tailwindcss/plugin";

/** @type {import('tailwindcss').Config} */
export default {
  content: ["./index.html", "./src/**/*.{js,ts,jsx,tsx}"],
  theme: {
    extend: {
      colors: {
        dark: "#121212",
        "4B": "#4B4B4B",
        "0B": "#0B0B0B",
        282828: "#282828",
        "8BEBBD": "#8BEBBD",
        f3505a: "#f3505a",
        E79E69: "#E79E69",
        "7D69E7": "#7D69E7",
        "8AD5FF": "#8AD5FF",
        E091CF: "#E091CF",
        FF967F: "#FF967F",
        FD8080: "#FD8080",
        "69E785": "#69E785",
        E76969: "#E76969",
        BEE769: "#BEE769",
        "69E7AA": "#69E7AA",
        "9E91E0": "#9E91E0",
        "d9d9d9d9": "#d9d9d9d9",
      },
      backgroundImage: {
        "linear-1":
          "linear-gradient(238deg, rgba(244, 129, 240, 0.07) 0%, rgba(255, 255, 255, 0.07) 100%)",
      },
      fontFamily: {
        sentic_bold: "Sentic_Bold",
        sentic_light: "Sentic_Light",
        corvetta: "Corvetta",
      },
      fontSize: {
        9: "9px",
        11: "11px",
        13: "13px",
      },
    },
  },
  plugins: [
    plugin(function ({ addUtilities }) {
      const newUtilities = {
        ".scrollbar-hide::-webkit-scrollbar": { display: "none" },
        ".scrollbar-hide": {
          "scrollbar-width": "none",
          "-ms-overflow-style": "none",
        },
      };
      addUtilities(newUtilities);
    }),
  ],
};
