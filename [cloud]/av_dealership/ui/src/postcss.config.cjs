module.exports = {
  plugins: {
    "postcss-preset-mantine": {},
    "postcss-simple-vars": {
      variables: {
        "mantine-breakpoint-xs": "45em", // ~720px
        "mantine-breakpoint-sm": "67.5em", // ~1080px
        "mantine-breakpoint-md": "90em", // ~1440px
        "mantine-breakpoint-lg": "120em", // ~1920px (1080p)
        "mantine-breakpoint-xl": "160em", // ~2560px (4K UHD)
      },
    },
  },
};
