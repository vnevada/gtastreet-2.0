<script setup>
    import {  } from "vue";
    import { DefaultData } from "@/stores/index";
    import { storeToRefs } from "pinia";

    const StoreData = DefaultData();
    const { chatMessages } = storeToRefs(StoreData);
</script>

<template>
    <div v-for="(message, index) in chatMessages" :key="index" class="w-full h-max flex items-start gap-x-[.4167vw] first:mt-[.3125vw] mb-[.7292vw] last:mb-[.3125vw] pl-[.9375vw]">
        <img :src="message.photo" :alt="message.name" class="w-[2.1875vw] h-[2.1875vw] rounded-[.2083vw] object-contaion" />
        <div class="flex flex-col items-start w-full gap-y-[.2604vw]">
            <div class="flex items-center w-full justify-between">
                <div class="flex items-center gap-x-[.3125vw]">
                    <p class="font-['Gilroy-Bold'] text-[#FFF] text-[.7292vw] leading-tight">{{ message.sender }}</p>
                    <div class="flex items-center gap-x-[.1563vw]">
                        <img src="/star.svg" alt="start" class="w-[.4167vw] h-[.4167vw] object-contain drop-shadow-primary-blue" />
                        <p class="font-['Gilroy-Bold'] text-[#8DFFDE] text-[.7292vw] leading-tight drop-shadow-primary-blue">{{ StoreData.GetLevel(message.xp) }} LVL</p>
                    </div>
                </div>
                <div class="flex items-center justify-center w-max p-[.3125vw] bg-[#FFF]/4 rounded-[.1563vw]">
                    <p class="font-['Gilroy-Bold'] text-[#FFF]/40 text-[.7292vw] leading-none">{{ message.time }}</p>
                </div>
            </div>
            <p class="w-[13.4896vw] font-['Gilroy-Medium'] text-[.6771vw] text-[#4C4E4D] leading-tight">{{ message.message }}</p>
        </div>
    </div>
</template>
