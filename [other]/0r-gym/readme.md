# 0R-GYM Script Documentation

## 1. Config.Exercises

This section defines props that can be used for exercises and their associated animations, camera settings, and skill progression.

### Example Configuration:

```lua
["prop_muscle_bench_01"] = {
    ["exerciseAnimDict"] = "amb@prop_human_seat_muscle_bench_press@idle_a", -- Exercise Animation Dictionary
    ["exerciseAnimName"] = "idle_a", -- Exercise Animation Name
    ["exitAnimDict"] = "amb@prop_human_seat_muscle_bench_press@exit", -- Exit Animation Dictionary
    ["exitAnimName"] = "exit", -- Exit Animation Name
    ["idleAnimDict"] = "amb@lo_res_idles@", -- Idle Animation Dictionary
    ["idleAnimName"] = "prop_human_seat_muscle_bench_lo_res_base", -- Idle Animation Name
    ["exerciseProp"] = "prop_barbell_02", -- Exercise Prop
    ["doubleProp"] = false, -- Double Prop (recommended not to change)
    ["cameraDisable"] = false, -- Disable Camera (recommended not to change)
    ["gainedSkill"] = "Strength", -- Skill gained through this exercise
    ["exerciseUnit"] = "weight" -- Exercise Unit
}
```

## 2. Config.CustomExercises

This section allows you to define custom exercises at specific coordinates. Players can perform these exercises with or without props. Each entry in the Config.CustomExercises table represents a unique exercise spot, and exercises can be configured with different animations, heading, props, and optional camera settings.

## Key Components:
- exerciseAnimDict & exerciseAnimName: Define the animation dictionary and name for the exercise when performed.
- exitAnimDict & exitAnimName: Manage the animation when the player exits the exercise.
- idleAnimDict & idleAnimName: Define the idle state animation while the player is in position but not actively exercising.
- exerciseCoords: Specifies the exact coordinates where the exercise can be performed.
- exerciseHeading: Determines the player's direction during the exercise.
- exerciseProp: Defines if a prop is used during the exercise.
- doubleProp: Specifies whether two props are required.
- cameraDisable: Toggles the camera view during the exercise.
- gainedSkill: Defines the skill gained (e.g., Strength).
- exerciseUnit: Sets the unit of the exercise (e.g., weight).

### Example Configuration:

```lua
["free"] = {
    ["exerciseAnimDict"] = "amb@world_human_sit_ups@male@enter", -- Exercise Animation Dictionary
    ["exerciseAnimName"] = "base", -- Exercise Animation Name
    ["exitAnimDict"] = "amb@world_human_sit_ups@male@exit", -- Exit Animation Dictionary
    ["exitAnimName"] = "exit", -- Exit Animation Name
    ["idleAnimDict"] = "amb@world_human_sit_ups@male@idle_a", -- Idle Animation Dictionary
    ["idleAnimName"] = "idle_a", -- Idle Animation Name
    ["exerciseCoords"] = { -- Coordinates for the Exercise Spot
        vector3(-1204.24, -1557.34, 4.62),
        vector3(-1200.85, -1577.23, 4.61),
        vector3(-1197.03, -1579.31, 4.61)
    },
    ["exerciseHeading"] = 160, -- Exercise Heading
    ["exerciseProp"] = "", -- No prop for this exercise
    ["doubleProp"] = nil, -- Double Prop (recommended not to change)
    ["cameraDisable"] = true, -- Disable Camera (recommended not to change)
    ["gainedSkill"] = "Strength", -- Skill gained through this exercise
    ["exerciseUnit"] = "weight" -- Exercise Unit
}
```

## Prop Creation System:

In some custom exercises, props can be generated at specific coordinates. The system allows you to spawn props automatically at the designated locations when the exercise starts. This is particularly useful when creating custom exercise areas or gyms.

- propCoords: Defines the location and heading for the props to be placed. Each propCoords entry has a vector4 that includes x, y, z coordinates, and a heading.

```lua
["Prop Name"] = {
    ["offsetX"] = 0.0,
    ["offsetY"] = 0.0,
    ["offsetHeight"] = 0.3, -- Adjusts the height of the prop
    ["propCoords"] = {
        {coords = vector4(x, y, z, heading)}
    }
}
```