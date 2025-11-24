<script setup>
    import { } from "vue";
    import { DefaultData } from "@/stores/index";
    import { storeToRefs } from "pinia";
    import { motion } from "motion-v";

    const StoreData = DefaultData();
    const { locales } = storeToRefs(StoreData);
</script>

<template>
    <motion.div :initial="{ opacity: 0 }" :animate="{ opacity: 1 }" :transition="{ duration: 0.3, delay: 0.5 }" class="w-full h-[7.1875vw] bg-secondary-black relative">
        <img src="/left-top-squares.png" alt="squares" class="absolute top-0 left-0 w-[17.6042vw] h-[7.1875vw] z-[1]" />
        <div class="w-full h-full flex items-center justify-between relative z-[2] px-[1.4063vw]">
            <div class="flex items-center gap-x-[.7292vw]">
                <div class="w-[3.6458vw] h-[3.6458vw] flex items-center justify-center rounded-[.0521vw] border-[.0521vw] border-solid border-[#8DFFDE] bg-[#8DFFDE]/10">
                    <img src="/information.svg" alt="information" class="w-[.7813vw] h-[1.7708vw] object-contain" />
                </div>
                <div class="flex flex-col items-start gap-y-[.2083vw]">
                    <p class="font-['Gilroy-Bold'] text-[.8333vw] text-[#FFF] leading-none uppercase">{{ locales.information }}</p>
                    <p class="font-['Gilroy-Regular'] text-[.6771vw] text-[#FFF]/55 leading-[.7813vw] max-w-[33.0208vw]">{{ locales.information_description }}</p>
                </div>
            </div>
            <div class="flex flex-col items-center gap-y-[.3125vw]">
                <div class="min-w-[8.1771vw] h-[1.875vw] flex items-center justify-center border-[.026vw] border-solid border-[#00FFEA] bg-[#00FFEA]/10 hover:bg-[#00FFEA] transition-colors duration-300 group cursor-pointer" @click="StoreData.StartHouseRobbery()">
                    <p class="font-['Gilroy-Bold'] text-[.6771vw] text-[#00FFEA] leading-1 transition-colors duration-300 group-hover:text-[#101211]">{{ locales.start_robbery }}</p>
                </div>
                <div class="min-w-[8.1771vw] h-[1.875vw] flex items-center justify-center border-[.026vw] border-solid border-[#FFF] bg-[#FFF]/10 hover:bg-[#FFF] transition-colors duration-300 group cursor-pointer">
                    <p class="font-['Gilroy-Bold'] text-[.6771vw] text-[#FFF] leading-1 transition-colors duration-300 group-hover:text-[#101211]">{{ locales.robbery_information }}</p>
                </div>
            </div>
        </div>
    </motion.div>
</template>
