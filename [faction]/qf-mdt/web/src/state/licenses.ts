import { atom, useAtomValue, useSetAtom } from "jotai";

export interface license {
    sqlName: string;
    isText: boolean;
    translateLicense: string;
    licenseIcon: string;
}[]

const licenseAtom = atom<license[]>([])

export const useLicensesData = () => useAtomValue(licenseAtom)
export const useSetLicensesData = () => useSetAtom(licenseAtom)
