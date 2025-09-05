export interface CitizenData {
    firstname: string,
    lastname: string,
    dateofbirth: string,
    identifier: string,
    sex: string,
    picture: string,
    wanted: boolean,
    dangerous: boolean,
    job: {
        name: string,
        grade: number,
        grade_label: string,
        label: string
    },
    licenses: string[],
}

export interface VehicleData {
    plate: string,
    owner: string,
    ownerIdentifier: string,
    model: string
}