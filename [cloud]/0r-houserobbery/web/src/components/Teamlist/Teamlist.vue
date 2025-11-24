<script setup>
    import { } from "vue";
    import { DefaultData } from "@/stores/index";
    import { storeToRefs } from "pinia";
    import { motion } from "motion-v";

    import MemberView from "./components/MemberView.vue";
    import InviteView from "./components/InviteView.vue";

    const StoreData = DefaultData();
    const { teamList, locales } = storeToRefs(StoreData);
</script>

<template>
    <motion.div :initial="{ x: '-25%', opacity: 0 }" :animate="{ x: 0, opacity: 1 }" :transition="{ duration: 0.3, delay: 0.5 }" class="relative h-[18.125vw] w-[17.7083vw] bg-[#141615] px-[.9375vw] pt-[1.1458vw] pb-[1.1979vw]">
        <img src="/right-top-squares.png" alt="squares" class="absolute top-0 right-0 z-[0] h-[9.375vw] w-[11.875vw] object-contain" draggable="false" />
        <div class="relative z-[2] flex h-full flex-col items-start justify-between">
            <div class="flex items-center gap-x-[.5208vw]">
                <div class="flex h-[.625vw] w-[.625vw] rotate-45 items-center justify-center bg-[#8DFFDE]/15">
                    <div class="h-[.2083vw] w-[.2083vw] bg-[#8DFFDE]"></div>
                </div>
                <p class="font-['Gilroy-Bold'] text-[.7813vw] leading-none text-[#FFF] uppercase">{{ locales.team_list }}</p>
            </div>
            <div class="flex w-full flex-col gap-y-[.4167vw]">
                <div v-for="(num, index) in 4" :key="index" class="w-full">
                    <MemberView v-if="teamList[num-1]" :data="teamList[num-1]" />
                    <InviteView v-else />
                </div>
            </div>
        </div>
    </motion.div>
</template>
