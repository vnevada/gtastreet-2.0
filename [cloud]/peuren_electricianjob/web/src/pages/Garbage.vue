<script setup>
    import { useGlobalState } from '../stores/globalStore';    
    import { fetchNui } from '../utils';
    import { ref } from "vue";
    import ProgressBar from 'primevue/progressbar';
    import locale from "../locale";

    const value = ref(20);

    const globalState = useGlobalState();   
    const pageData = globalState.pageData.value;
</script>

<template>
    <div class="Container">
        <div class="Stock">            
            <div class="Header">{{ locale('stock', 'garbage_center_header') }}</div>
            <div class="Description">{{ locale('stock', 'garbage_center_description') }}</div>
            <div class="ProgressBar">
                <ProgressBar :value="(pageData.stock['depot'].amount / pageData.stock['depot'].max) * 100"> {{ pageData.stock['depot'].amount }}/{{ pageData.stock['depot'].max }} </ProgressBar>
            </div>
        </div>
        <div class="Stock">            
            <div class="Header">{{ locale('stock', 'recycle_center_header') }}</div>
            <div class="Description">{{ locale('stock', 'recycle_center_description') }}</div>
            <div class="ProgressBar">
                <ProgressBar :value="(pageData.stock['recycling'].amount / pageData.stock['recycling'].max) * 100"> {{ pageData.stock['recycling'].amount }}/{{ pageData.stock['recycling'].max }} </ProgressBar>
            </div>
        </div>
    </div>
</template>

<style scoped lang="scss">
    .Container {
        display: flex;
        flex-flow: column;
        gap: 2vh;
        width: 100%;
        height: 100%;

        .Stock {
            display: flex;
            align-items: center;
            flex-flow: column;
            gap: 2vh;
            width: 100%;
            height: 100%;
            background-color: rgb(32, 32, 32);
            border-radius: 0.5vh;

            .Header {
                color: white;
                font-size: 2vh;
                font-weight: bold;
                width: 100%;
                padding-top: 2vh;
                padding-left: 2vh;
                padding-right: 2vh;
            }

            .Description {
                color: rgb(163, 163, 163);
                font-size: 1.5vh;
                width: 100%;
                padding-left: 2vh;
                padding-right: 2vh;
            }

            .ProgressBar {
                width: 100%;
                padding-left: 2vh;
                padding-right: 2vh;
            }

            .Icon {
                display: flex;
                justify-content: center;
                width: 10vh;
                height: 100%;
                font-size: 5vh;
                padding: 1vh;   
                color: rgb(114, 221, 104);
            }
        }
    }
</style>