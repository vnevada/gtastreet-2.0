<script setup>
    import { onMounted, computed } from "vue";
    import { DefaultData } from "@/stores/index";
    import { storeToRefs } from "pinia";
    import { FetchNUI } from "@/utils";
    import { motion, AnimatePresence } from "motion-v";

    const StoreData = DefaultData();
    const { shows, tasks, locales } = storeToRefs(StoreData);

    onMounted(() => {
        window.addEventListener('keydown', (event) => {
            if (event.key.toUpperCase() === 'B') {
                shows.value.tasks = !shows.value.tasks;
            };
        });
    });
</script>

<template>
    <div class="w-[18.75vw] h-max bg-[#1012118C] relative p-[.8333vw] transition-all duration-300 overflow-hidden">
        <img src="/left-top-squares.png" alt="squares" class="absolute top-0 left-0 w-[17.6042vw] h-[7.1875vw] z-[1]" />
        <div class="w-full h-max flex items-center justify-between relative z-[2]">
            <div class="flex items-center gap-x-[.3125vw]">
                <div class="flex items-center justify-center px-[.4167vw] py-[.3646vw] bg-[#8DFFDE]">
                    <p class="font-['Gilroy-Bold'] text-[.7292vw] leading-tight text-[#1E1E1E]">{{ locales.progress }}</p>
                </div>
            </div>
            <div class="w-max h-max flex items-center justify-between gap-x-[.5208vw] px-[.4167vw] py-[.3646vw] bg-[#FFF]/10">
                <p class="font-['Gilroy-Bold'] text-[#FFF] text-[.7292vw] leading-tight line-clamp-1">{{ locales.remaining_time }}</p>
                <p class="font-['Gilroy-Bold'] text-[#FFF] text-[.7292vw] leading-tight line-clamp-1 min-w-[1.6146vw] text-center">{{ StoreData.RemainingTimeTasks() }}</p>
            </div>
        </div>
        <p class="mt-[1.25vw] mb-[1.0417vw] h-max w-full font-['Gilroy-Bold'] text-[#FFF] text-[.7292vw] leading-tight line-clamp-3">{{ tasks.message }}</p>
        <AnimatePresence>
            <motion.div :initial="{ height: '0px', opacity: 0 }" :animate="{ height: 'auto', opacity: 1}" :exit="{ height: '0vw', opacity: 0 }" :transition="{ duration: 0.3 }" v-if="shows.tasks" class="w-full h-max flex flex-col items-start gap-[.4167vw]">
                <motion.div v-for="(item, index) in tasks.list" :key="index" :initial="{ x: '-25px', opacity: 0 }" :animate="{ x: 0, opacity: 1 }" :exit="{ opacity: 0 }" :transition="{ duration: 0.3, delay: shows.tasks ? 0.2 + 0.1 * index : 0.0 }" class="flex items-center gap-x-[.5208vw]">
                    <div class="flex h-[.625vw] w-[.625vw] rotate-45 items-center justify-center bg-[#8DFFDE]/15">
                        <div class="h-[.2083vw] w-[.2083vw] bg-[#8DFFDE]"></div>
                    </div>
                    <p class="font-['Gilroy-Bold'] text-[.7292vw] leading-tight line-clamp-3" :class="item.completed ? 'text-[#FFF]/55 !decoration-solid !decoration-white/55 !line-through' : 'text-[#FFF]'">{{ item.message }}</p>
                </motion.div>
            </motion.div>
        </AnimatePresence>
        <div class="flex items-center gap-x-[.2083vw] w-full" :class="shows.tasks ? 'mt-[1.0417vw]' : 'mt-[0]'">
            <p class="font-['Gilroy-Bold'] text-[#FFF] text-[.7292vw] leading-tight line-clamp-3">{{ locales.press }}</p>
            <div class="w-[1.1979vw] h-[1.1979vw] flex items-center justify-center bg-[#FFF]/10">
                <p class="font-['Gilroy-Bold'] text-[#FFF] text-[.7292vw] leading-none line-clamp-1">{{ locales.b }}</p>
            </div>
            <p class="font-['Gilroy-Bold'] text-[#FFF] text-[.7292vw] leading-tight line-clamp-3">{{ locales.open_details_menu }}</p>
        </div>
    </div>
</template>
