<script setup>
    import { } from "vue";
    import { DefaultData } from "@/stores/index";
    import { storeToRefs } from "pinia";

    const StoreData = DefaultData();
    const { locales, inputs } = storeToRefs(StoreData);
</script>

<template>
    <div class="w-full h-[3.125vw] flex items-center justify-between bg-[#141615] pl-[.9375vw]">
        <input type="text" v-model="inputs.chat" class="w-[13.5417vw] h-full bg-transparent text-[#FFF] placeholder:text-[#9C9E9D] font-['Gilroy-Medium'] text-[.7292vw] leading-none border-none outline-none" :placeholder="locales.type_message" />
        <div class="w-[3.2292vw] h-full flex items-center justify-center cursor-pointer" @click="StoreData.SendMessage()">
            <img src="/send.svg" alt="send" class="w-[.9896vw] h-[.8333vw] object-bottom" />
        </div>
    </div>
</template>
