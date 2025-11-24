<script setup>
    import { } from "vue";
    import { DefaultData } from "@/stores/index";
    import { storeToRefs } from "pinia";

    const StoreData = DefaultData();
    const { playerData, locales } = storeToRefs(StoreData);

    const props = defineProps({
        data: {
            type: Object,
            required: true
        }
    });
</script>

<template>
    <div class="w-[15.8333vw] h-[3.125vw] bg-[#171918] flex items-center justify-between pl-[.4688vw] pr-[.8333vw]">
        <div class="flex items-center gap-x-[.7292vw]">
            <img :src="props?.data?.photo" alt="profile-photo" class="w-[2.1875vw] h-[2.1875vw] object-contain rounded-[.2083vw]" draggable="false" />
            <div class="flex items-start flex-col gap-y-[.3125vw]">
                <div class="flex items-center gap-x-[.1563vw]">
                    <img src="/star.svg" alt="start" class="w-[.4167vw] h-[.4167vw] object-contain drop-shadow-secondary" draggable="false" />
                    <p class="font-['Gilroy-Bold'] text-[.625vw] leading-none text-[#8DFFDE] drop-shadow-secondary">{{ StoreData.GetLevel(props?.data?.xp) }} {{ locales.lvl }}</p>
                </div>
                <p class="font-['Gilroy-Bold'] text-[.6771vw] leading-tight text-[#FFF]">{{ props?.data?.name }}</p>
            </div>
        </div>
        <div class="w-[1.4583vw] h-[1.4583vw] flex items-center justify-center bg-[#8DFFDE1A] hover:bg-[#8DFFDE33] transition-colors duration-300 cursor-pointer" @click="playerData.source === props?.data?.source ? StoreData.LeaveTeam() : StoreData.KickMember(props?.data)">
            <img src="/logout.svg" alt="logout" class="w-[.626vw] h-[.626vw] object-contain" draggable="false" />
        </div>
    </div>
</template>
