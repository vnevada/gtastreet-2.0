<script setup>
    import { } from "vue";
    import { DefaultData } from "@/stores/index";
    import { storeToRefs } from "pinia";
    import { motion } from "motion-v";

    const StoreData = DefaultData();
    const { noise } = storeToRefs(StoreData);
</script>

<template>
    <motion.div :initial="{ y: '25%', opacity: 0 }" :animate="{ y: 0, opacity: 1 }" :transition="{ duration: 0.3, delay: 0.7 }" class="flex flex-col items-start gap-y-[.3125vw] mt-[.625vw] w-[11.4583vw]">
        <div class="w-full h-[.625vw] bg-[#FFF]/20 flex items-center justify-start relative">
            <div class="absolute top-0 left-0 h-full bg-[#8DFFDE] !transition-all" :style="{ width: `${noise}%` }"></div>
        </div>
    </motion.div>
</template>
