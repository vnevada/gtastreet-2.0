<script setup>
    import { } from "vue";
    import { DefaultData } from "@/stores/index";
    import { storeToRefs } from "pinia";

    const StoreData = DefaultData();
    const { locales } = storeToRefs(StoreData);
</script>

<template>
    <div class="w-[15.8333vw] h-[3.125vw] bg-[#171918] flex items-center justify-between pl-[.4688vw] pr-[.8333vw]">
        <div class="flex items-center gap-x-[.7292vw]">
            <div class="w-[2.1875vw] h-[2.1875vw] flex items-center justify-center object-contain rounded-[.2083vw] bg-[#8DFFDE1A] border-[.0521vw] border-solid border-[#8DFFDE]">
                <img src="/add-member.svg" alt="add-member" class="w-[1.25vw] h-[1.25vw] object-contain" draggable="false" />
            </div>
            <div class="flex items-start flex-col">
                <p class="font-['Gilroy-Bold'] text-[.7292vw] leading-tight text-[#FFF]">{{ locales.invite_player_header }}</p>
                <p class="font-['Gilroy-SemiBold'] text-[.625vw] leading-tight text-[#4C4E4D]">{{ locales.invite_player_descriptiom }}</p>
            </div>
        </div>
        <div class="w-[1.4583vw] h-[1.4583vw] flex items-center justify-center bg-[#8DFFDE1A] hover:bg-[#8DFFDE33] transition-colors duration-300 cursor-pointer" @click="StoreData.InviteMember()">
            <img src="/plus.svg" alt="plus" class="w-[.626vw] h-[.626vw] object-contain" draggable="false" />
        </div>
    </div>
</template>
