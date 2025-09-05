import {atom, useAtom, useAtomValue, useSetAtom} from "jotai"
import { NavBarData } from "../types/navbar"

const atomData = atom<NavBarData | null>(null)

export const useNavbarData = () => useAtomValue(atomData)
export const useSetNavbarData = () => useSetAtom(atomData)