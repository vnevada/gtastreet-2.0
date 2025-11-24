<script setup>
    import { } from "vue";
    import { DefaultData } from "@/stores/index";
    import { storeToRefs } from "pinia";
    import { motion } from "motion-v";

    const StoreData = DefaultData();
    const { locales, inputs } = storeToRefs(StoreData);
</script>

<template>
    <motion.div :initial="{ opacity: 0 }" :animate="{ opacity: 1 }" :transition="{ duration: 0.3, delay: 0.5 }" class="w-full h-[6.4583vw] flex flex-col items-start px-[.9375vw] pb-[.9375vw] pt-[1.0417vw] gap-y-[.7292vw] bg-[#101211]">
        <div class="flex items-center gap-x-[.5208vw]">
            <div class="flex h-[.625vw] w-[.625vw] rotate-45 items-center justify-center bg-[#8DFFDE]/15">
                <div class="h-[.2083vw] w-[.2083vw] bg-[#8DFFDE]"></div>
            </div>
            <p class="font-['Gilroy-Bold'] text-[.7813vw] leading-none text-[#FFF] uppercase">{{ locales.list_location }}</p>
        </div>
        <div class="w-full h-[2.8125vw] flex items-center justify-start px-[.8854vw] gap-x-[.5208vw] bg-[#D9D9D908] border-[.0521vw] border-solid border-[#ffffff08] hover:border-[#ffffff14] focus:border-[#ffffff14] transition-colors duration-300">
            <img src="/search.svg" alt="search" class="w-[.8333vw] h-[.8333vw] object-contain" draggable="false" />
            <input type="text" v-model="inputs.search" class="w-full h-full font-['Gilroy-Medium'] bg-transparent text-[.7292vw] text-[#FFF] placeholder:text-[#9C9E9D] px-[.4167vw] border-none outline-none" :placeholder="locales.search_name" />
        </div>
    </motion.div>
</template>
