CONFIG = {
    helpMessages = {
        start_controlling = 'Press ~INPUT_CONTEXT~ to control the car lift',
        control =
        'Use ~INPUT_FRONTEND_UP~ to lift and ~INPUT_FRONTEND_DOWN~ to lower \n~INPUT_CONTEXT~ to stop controlling the lift'
    },

    lift = {
        model = `int_haos_mechanic_lift_arms`,
        distance = 2.5,
        locations = {
            { coords = vec4(-307.39553833008, -1405.6434326172, 30.608428955078, 0.00) },
            { coords = vec4(-302.01721191406, -1405.6434326172, 30.608428955078, 0.00) },
        }
    }
}
