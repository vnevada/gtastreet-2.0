<script setup>
import { DefaultData } from '@/stores/index'
import { storeToRefs } from 'pinia'
import { computed } from 'vue';

const data = DefaultData()
const { selectedLocation, inputs } = storeToRefs(data)

const props = defineProps({
    data: {
        type: Array,
        required: true
    }
});

const filteredLocations = computed(() => {
    let locations = props.data

    if (inputs.value.search.trim() !== '') {
        const query = inputs.value.search.toLowerCase()
        locations = locations.filter(location =>
            location.name.toLowerCase().includes(query)
        )
    }

    return locations
});

</script>

<template>
    <div v-for="(location) in filteredLocations" :key="location.id" class="w-[7.7604vw] h-[8.1771vw] rounded-[.2083vw] border-[.0521vw] border-solid flex flex-col items-center p-[.3125vw] transition-all duration-300 gap-y-[.2083vw] cursor-pointer" :class="selectedLocation === location.id ? 'border-[#8DC53F]' : ' border-[#222222] hover:border-[#4E4B4B]'" @click="selectedLocation = location.id">
        <img src="/bg.png" alt="bg" class="min-w-[7.1354vw] min-h-[5.3646vw] w-[7.1354vw] h-[5.3646vw] object-cover rounded-[.1042vw]">
        <div class="flex flex-col items-center w-full">
            <div class="w-full flex items-center justify-between">
                <p class="text-[#FFFFFF] text-[.5208vw] font-gilroy-regular line-clamp-1 text-nowrap">{{ location.name }}</p>
                <p class="text-[#FFFFFF]/55 text-[.5208vw] font-gilroy-regular line-clamp-1 text-nowrap">${{ location?.rewards?.money ?? 0 }}</p>
            </div>
            <div class="flex flex-col items-center w-full">
                <div class="w-full flex items-center justify-between">
                    <p class="text-[#FFFFFF] text-[.5208vw] font-gilroy-regular line-clamp-1 text-nowrap">{{ location?.rewards?.xp ?? 0 }}</p>
                    <p class="text-[#FFFFFF] text-[.5208vw] font-gilroy-regular line-clamp-1 text-nowrap">5000 EXP</p>
                </div>
                <div class="w-full h-[.1042vw] relative bg-[#FFFFFF]/30">
                    <div class="h-[.1042vw] absolute top-0 left-0 bg-[#8DC53F]" :style="{ width: `${location?.rewards?.xp / 5000 * 100}%` }"></div>
                </div>
            </div>
        </div>
    </div>
</template>