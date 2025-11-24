<script setup>
    import { onMounted } from "vue";
    import { DefaultData } from "@/stores/index";
    import { storeToRefs } from "pinia";
    import { motion } from "motion-v";

    import Message from "./components/Message.vue";
    import Input from "./components/Input.vue";

    const StoreData = DefaultData();
    const { locales } = storeToRefs(StoreData);

    onMounted(() => {
        const chatContainer = document.querySelector("#messages");
        if (chatContainer) {
            chatContainer.scrollTop = chatContainer.scrollHeight;
        }
    });
</script>

<template>
    <motion.div :initial="{ x: '-25%', opacity: 0 }" :animate="{ x: 0, opacity: 1 }" :transition="{ duration: 0.3, delay: 0.6 }" class="relative h-[16.3542vw] w-[17.7083vw] bg-[#101211]">
        <img src="/right-top-squares.png" alt="squares" class="absolute top-0 right-0 z-[0] h-[9.375vw] w-[11.875vw] object-contain" draggable="false" />
        <div class="relative z-[2] flex h-full flex-col items-start justify-between">
            <div class="flex w-full h-[3.125vw] items-center gap-x-[.5208vw] border-b-[.0521vw] border-solid border-[#ffffff08] px-[.9375vw]">
                <div class="flex h-[.625vw] w-[.625vw] rotate-45 items-center justify-center bg-[#8DFFDE]/15">
                    <div class="h-[.2083vw] w-[.2083vw] bg-[#8DFFDE]"></div>
                </div>
                <p class="font-['Gilroy-Bold'] text-[.7813vw] leading-none text-[#FFF] uppercase">{{ locales.global_chat }}</p>
            </div>
            <div class="flex w-full flex-col">
                <div id="messages" class="flex h-[10.4167vw] w-full flex-col overflow-y-auto overflow-x-hidden pr-[.5208vw]">
                    <Message />
                </div>
                <Input />
            </div>
        </div>
    </motion.div>
</template>
