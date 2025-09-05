export interface DoubleModalT {
    label: string,
    onSubmit: (arg1: string, arg2: string) => void,
    onCancel: () => void,
    firstPlaceholder: string,
    secondPlaceholder: string,
    submitLabel: string,
}

export interface DoubleModalEditT {
    label: string,
    onSubmit: (arg1: string, arg2: string) => void,
    onDelete: () => void,
    onCancel: () => void,
    firstPlaceholder: string,
    secondPlaceholder: string,
    submitLabel: string,
    deleteLabel: string,
    inputdata1?: string,
    inputdata2?: string,
}

export interface SingleModalT {
    label: string,
    onSubmit: (arg1: string) => void,
    onCancel: () => void,
    placeholder: string,
    submitLabel: string,
    content?: string,
}

export interface DeleteModalT {
    label: string,
    text: string,
    onSubmit: (arg1: any) => void,
    onCancel: () => void,
    submitLabel: string,
    cancelLabel: string,
    extraData?: any
}

export interface MultipleModalT {
    label: string,
    onEdit: (arg1: any) => void,
    onDelete: (arg1: any) => void,
    onCancel: () => void,
    editLabel: string,
    deleteLabel: string,
    cancelLabel: string,
    extraData?: any
}