import { atom, useAtomValue, useSetAtom } from "jotai"

export interface PoliceCars {
    identifier: string,
    firstname: string,
    lastname: string,
    avatar: string,
    online: string,
    hours?: number,
    isPolice: boolean,
    cars?: {
        id: number,
        name: string,
        model: any,
        plate: string,
        picture: string,
    }[]
}[]

export interface PoliceCarsAvaiable {
    name: string,
    resp: string,
    picture: string,
}[]

const atomp = atom<PoliceCars[]>([])
const atomr = atom<PoliceCarsAvaiable[]>([])

export const usePoliceCarsData = () => useAtomValue(atomp)
export const useSetPoliceCarsData = () => useSetAtom(atomp)

export const usePoliceCarListData = () => useAtomValue(atomr)
export const useSetPoliceCarListData = () => useSetAtom(atomr)