import { ref } from 'vue';
import { createGlobalState } from '@vueuse/core';

export const useMinigameStore = createGlobalState(() => {
    const visibleMinigame = ref(null);

    const toolsData = ref({
        tools: [],
        tasks: [],
        timePerTask: 5,
        tasksToComplete: 5
    });

    const fusePatternData = ref({
        patternLength: 2,
        maxLevel: 1,
        patternsToComplete: 3
    });

    const distributorData = ref({
        generators: [],
        consumers: [],
        maxOutageTime: 10,
        gameDurationTarget: 30
    });

    const cablesData = ref({
        cableSpeed: 15,
        maxMissedDefects: 3,
        totalDefectsToSpawn: 10,
        scannerPosition: 25,
        defectScanWindow: 25
    });

    const showMinigame = (name) => {
        visibleMinigame.value = name;
    };

    const hideMinigame = () => {
        visibleMinigame.value = null;
    };

    const updateToolsData = (data) => {
        toolsData.value = { ...toolsData.value, ...data };
    };

    const updateFusePatternData = (data) => {
        fusePatternData.value = { ...fusePatternData.value, ...data };
    };

    const updateDistributorData = (data) => {
        distributorData.value = { ...distributorData.value, ...data };
    };

    const updateCablesData = (data) => {
        cablesData.value = { ...cablesData.value, ...data };
    };

    window.addEventListener("message", (event) => {
        switch (event.data.type) {
            case "showMinigame":
                showMinigame(event.data.name);
                break;
            case "toolsData":
                updateToolsData(event.data.value);
                break;
            case "fusepatternData":
                updateFusePatternData(event.data.value);
                break;
            case "distributorData":
                updateDistributorData(event.data.value);
                break;
            case "cablesData":
                updateCablesData(event.data.value);
                break;
        }
    });

    return {
        visibleMinigame,
        toolsData,
        fusePatternData,
        distributorData,
        cablesData,
        showMinigame,
        hideMinigame
    };
});
