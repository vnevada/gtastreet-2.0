/// <reference types="vite/client" />

export type dummy = any;

interface SequenceKey {
    value: string
    pressed: boolean
}

interface PromptProps {
    spinning: boolean;
    success?: boolean;
    damage?: boolean;
}

interface LockProps {
    angle: number;
    cracked: boolean;
}

interface Key {
    key: string,
    time: number,
    uuid: string
}