import { atom, useAtom, useAtomValue, useSetAtom } from "jotai";


const playerHours = atom<number>(0)

export const usePlayerHours = () => useAtomValue(playerHours)
export const useSetPlayerHours = () => useSetAtom(playerHours)