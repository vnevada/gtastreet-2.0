<script setup>
    import { } from "vue";
    import { DefaultData } from "@/stores/index";
    import { storeToRefs } from "pinia";
    import { motion } from "motion-v";

    const StoreData = DefaultData();
    const { playerData, locales, inputs } = storeToRefs(StoreData);
</script>

<template>
    <motion.div :initial="{ x: '-25%', opacity: 0 }" :animate="{ x: 0, opacity: 1 }" :transition="{ duration: 0.3, delay: 0.4 }" class="relative h-[9.375vw] w-[17.7083vw] bg-[#101211] px-[.9375vw] pt-[1.0938vw] pb-[1.0417vw]">
        <img src="/right-top-squares.png" alt="squares" class="absolute top-0 right-0 z-[0] h-[9.375vw] w-[11.875vw] object-contain" draggable="false" />
        <img src="/gta-character.png" alt="gta-character" class="absolute right-0 bottom-0 z-[1] h-[8.2813vw] w-[7.3958vw] object-contain mix-blend-luminosity" draggable="false" />
        <div class="relative z-[2] flex h-full flex-col items-start justify-between">
            <div class="flex items-center gap-x-[.5208vw]">
                <div class="flex h-[.625vw] w-[.625vw] rotate-45 items-center justify-center bg-[#8DFFDE]/15">
                    <div class="h-[.2083vw] w-[.2083vw] bg-[#8DFFDE]"></div>
                </div>
                <p class="font-['Gilroy-Bold'] text-[.7813vw] leading-none text-[#FFF] uppercase">{{ locales.illegal_nickname }}</p>
            </div>
            <div class="flex w-full flex-col gap-y-[.8854vw]">
                <p class="font-['Gilroy-Medium'] text-[.6771vw] leading-tight w-[11.6146vw] line-clamp-2 text-[#929493]">{{ locales.illegal_nickname_description }}</p>
                <div class="flex items-center gap-x-[.3125vw]">
                    <input type="text" v-model="inputs.username" class="h-[1.6667vw] w-[11.0417vw] font-['Gilroy-Medium'] bg-[#dbdbdb08] border-[.0521vw] border-solid border-[#ffffff08] hover:border-[#ffffff14] focus:border-[#ffffff14] text-[.7292vw] text-[#FFF] placeholder:text-[#9C9E9D] px-[.4167vw] transition-colors duration-300 outline-none" :placeholder="playerData?.name" />
                    <div class="h-[1.6667vw] w-[4.4792vw] flex items-center justify-center bg-[#8DFFDE]/15 hover:bg-[#8DFFDE]/25 border-[.0521vw] border-solid border-[#ffffff08] hover:border-[#ffffff14] transition-colors duration-300 cursor-pointer gap-x-[.4167vw]" style="backdrop-filter: blur(.2604vw);" @click="StoreData.SetNickname()">
                        <div class="flex h-[.625vw] w-[.625vw] rotate-45 items-center justify-center bg-[#8DFFDE]/15">
                            <div class="h-[.2083vw] w-[.2083vw] bg-[#8DFFDE]"></div>
                        </div>
                        <p class="font-['Gilroy-Bold'] text-[.7292vw] text-[#8DFFDE]">{{ locales.save }}</p>
                    </div>
                </div>
            </div>
        </div>
    </motion.div>
</template>
