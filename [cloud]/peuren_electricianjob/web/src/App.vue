<script setup>
  import Header from "./components/Header.vue";
  import Home from "./pages/Home.vue";
  import StartJob from "./pages/StartJob.vue";
  import Group from "./pages/Groups.vue";
  import Skills from "./pages/Skills.vue";
  import tools from "./pages/minigames/tools.vue";
  import fuzepattern from "./pages/minigames/fuzepattern.vue";
  import distributor from "./pages/minigames/distributor.vue";
  import cables from "./pages/minigames/cables.vue";
  import Tablet from "./pages/Tablet.vue";
  import Task from "./pages/Task.vue";

  import { useGlobalState } from "./stores/globalStore";
  import { useMinigameStore } from "./stores/minigameStore";
  
  const globalState = useGlobalState();
  const minigameStore = useMinigameStore();

  const loadMinigameData = (minigame) => {
    fetch(`https://${GetParentResourceName()}/loadMinigameData`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ minigame })
    }).catch(err => console.error('Failed to load minigame data:', err));
};
</script>

<template>
    <div class="MainContainer">
        <Tablet v-if="globalState.visible.value && globalState.currentTab.value == 'tablet'"></Tablet>
        <tools v-if="minigameStore.visibleMinigame.value === 'tools'"
                    @mounted="loadMinigameData('tools')"
                    @close="minigameStore.hideMinigame()"/>
        <fuzepattern v-if="minigameStore.visibleMinigame.value === 'fuzepattern'"></fuzepattern>
        <distributor v-if="minigameStore.visibleMinigame.value === 'distributor'"></distributor>
        <cables v-if="minigameStore.visibleMinigame.value === 'cables'"></cables>
        <div class="Content" v-if="globalState.visible.value && globalState.currentTab.value != 'tablet'">
          <Header v-if="globalState.currentTab.value != 'current'" />
          <div class="Contents">
            <Home v-if="globalState.currentTab.value == 'job'" />
            <StartJob v-if="globalState.currentTab.value == 'start-job'" />
            <Group v-if="globalState.currentTab.value == 'join-group'" />
            <Skills v-if="globalState.currentTab.value == 'skills'" />
          </div>
        </div>
    </div>
    <Task />
</template>

<style scoped lang="scss">
  .MainContainer {
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;

    .Content {
      display: flex;
      align-items: center;
      flex-flow: column;
      width: 90vh;
      background-color: rgb(15, 15, 15);
      border-radius: 0.5vh;

      .Contents {
        display: flex;
        justify-content: center;
        align-items: center;
        height: 52vh;
        width: 100%;        
  
      }
    }
  }
</style>
