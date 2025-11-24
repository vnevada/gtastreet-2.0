/** @type {import('tailwindcss').Config} */
export default {
  mode: 'jit',
  content: [
    "./index.html",
    "./src/**/*.{vue,js,ts,jsx,tsx}",
  ],
  theme: {
    fontFamily: {
      'gilroy-bold': ['Gilroy-Bold'],
      'gilroy-semibold': ['Gilroy-SemiBold'],
      'gilroy-medium': ['Gilroy-Medium'],
      'gilroy-regular': ['Gilroy-Regular'],
    },
    extend: {},
  },
  plugins: [],
}