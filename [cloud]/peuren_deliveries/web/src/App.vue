<script setup>
  import Header from "./components/Header.vue";
  import Home from "./pages/Home.vue";
  import StartJob from "./pages/StartJob.vue";
  import SelectJobs from "./pages/SelectJobs.vue";
  import Rank from "./pages/Rank.vue";
  import Group from "./pages/Groups.vue";
  import Warehouse from "./pages/Warehouse.vue";
  import Task from "./pages/Task.vue";

  import { useGlobalState } from "./stores/globalStore";
  const globalState = useGlobalState();
</script>

<template>
  <div class="MainContainer" v-if="globalState.visible.value">
    <div class="Content">
      <Header v-if="globalState.currentTab.value != 'current'" />
      <div class="Contents">
        <Home v-if="globalState.currentTab.value == 'job'" />
        <SelectJobs v-if="globalState.currentTab.value == 'select-jobs'" />
        <StartJob v-if="globalState.currentTab.value == 'start-job' || globalState.currentTab.value == 'select-jobs'" />
        <Rank v-if="globalState.currentTab.value == 'rank'" />
        <Group v-if="globalState.currentTab.value == 'join-group'" />
        <Warehouse v-if="globalState.currentTab.value == 'warehouse'" />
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
