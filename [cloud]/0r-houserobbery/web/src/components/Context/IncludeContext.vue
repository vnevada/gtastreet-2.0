<script setup>
    import { } from "vue";
    import { DefaultData } from "@/stores/index";
    import { storeToRefs } from "pinia";
    import { motion, AnimatePresence } from "motion-v";

    const StoreData = DefaultData();
    const { context, inputs } = storeToRefs(StoreData);
</script>

<template>
    <AnimatePresence mode="wait">
        <motion.div :initial="{ opacity: 0 }" :animate="{ opacity: 1 }" :exit="{ opacity: 0 }"  :transition="{ duration: 0.3 }" v-if="context.include" class="w-full h-full bg-[#101211]/55 flex items-center justify-center absolute top- left-0 z-[1000]">
            <div class="w-[21.1458vw] h-max p-[.625vw] relative flex flex-col items-start justify-between overflow-hidden bg-[#101211] gap-y-[.7292vw]">
                <img src="/left-top-squares.png" alt="squares" class="absolute top-0 left-0 w-[17.6042vw] h-[7.1875vw] z-[1]" />
                <div class="flex items-center justify-between">
                    <div class="flex items-center justify-center px-[.4167vw] py-[.3646vw] bg-[#8DFFDE]">
                        <p class="font-['Gilroy-Bold'] text-[.7292vw] leading-tight text-[#1E1E1E]">{{ context.data.header }}</p>
                    </div>
                </div>
                <div class="flex flex-col items-start justify-between w-full h-max relative z-[2]">
                    <div class="flex flex-col items-start gap-y-[.2083vw] mt-[.4167vw] w-full">
                        <div v-for="(content, index) in context.data.contents" :key="index" class="w-full h-max flex items-center justify-start">
                            <p v-if="content.type == 'text'" class="font-['Gilroy-Regular'] text-[.6771vw] leading-tight line-clamp-4 max-w-[25.2083vw] text-[#FFF]/55">{{ content.label }}</p>
                            <input v-else-if="content.type == 'number'" type="number" v-model="inputs.id" class="w-full h-[1.6667vw] font-['Gilroy-Medium'] bg-[#dbdbdb08] border-[.0521vw] border-solid border-[#ffffff08] hover:border-[#ffffff14] focus:border-[#ffffff14] text-[.7292vw] text-[#FFF] placeholder:text-[#9C9E9D] px-[.4167vw] transition-colors duration-300 outline-none" :placeholder="content.label">
                        </div>
                    </div>
                    <div class="flex items-center w-full gap-x-[.4167vw] mt-[.5208vw]">
                        <div class="flex items-center justify-center relative py-[.3646vw] rounded-[.1042vw] w-[12.2396vw] transition-colors duration-300 cursor-pointer group bg-[#ff5151]/6 hover:bg-[#ff5151]" @click="context.data.buttons[0].action()">
                            <p class="font-['Gilroy-Bold'] text-[.7292vw] leading-tight line-clamp-1 transition-colors duration-300 text-[#ff5151] group-hover:text-[#FFF]">{{ context.data.buttons[0].name }}</p>
                        </div>
                        <div class="flex items-center justify-center relative py-[.3646vw] rounded-[.1042vw] w-[12.2396vw] transition-colors duration-300 cursor-pointer group bg-[#b3f25b]/6 hover:bg-[#b3f25b]" @click="context.data.buttons[1].action()">
                            <p class="font-['Gilroy-Bold'] text-[.7292vw] leading-tight line-clamp-1 transition-colors duration-300 text-[#b3f25b] group-hover:text-[#171918]">{{ context.data.buttons[1].name }}</p>
                        </div>
                    </div>
                </div>
            </div>
        </motion.div>
    </AnimatePresence>
</template>
