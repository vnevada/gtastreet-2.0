<script setup>
    import { ref, watch, computed, nextTick } from "vue";
    import { DefaultData } from "@/stores/index";
    import { storeToRefs } from "pinia";
    import { motion } from "motion-v";

    const StoreData = DefaultData();
    const { playerData, locales, inputs, selectedLocation } = storeToRefs(StoreData);

    const props = defineProps({
        data: {
            type: Object,
            required: true
        }
    });

    const showList = ref(true);

    const filteredLocations = computed(() => {
        let locations = props.data;

        if (inputs.value.search.trim() !== '') {
            const query = inputs.value.search.toLowerCase();
            locations = locations.filter((location) => location.name.toLowerCase().includes(query));
        };

        return locations;
    })

    watch(() => inputs.value.search, async () => {
        showList.value = false;
        await nextTick();
        showList.value = true;
    })

</script>

<template>
    <motion.div v-if="showList" v-for="(location, index) in filteredLocations" :key="index" :initial="{ opacity: 0 }" :animate="{ opacity: 1 }" :transition="{ duration: 0.3, delay: 0.5 + 0.1 * index}" class="w-[12.3333vw] h-[10.9375vw] flex flex-col items-center justify-between relative bg-[#101211] transition-all duration-300" :class="`${Number(location.level) <= Number(StoreData.GetLevel(playerData.xp)) ? 'cursor-pointer' : ''} ${location.id === selectedLocation ? '!opacity-100' : selectedLocation === null ? '' : '!opacity-50'}`" @click="StoreData.SelectLocation(location)">
        <div v-if="Number(location.level) > Number(StoreData.GetLevel(playerData.xp))" class="absolute top-0 left-0 w-full h-full bg-[#0C0E0D]/80 flex flex-col items-center justify-start z-[100] pt-[3.125vw]">
            <p class="font-['Gilroy-Bold'] text-[.9375vw] text-[#FFF] leading-none line-clamp-3">{{ location.level }} {{ locales.lvl }}</p>
            <p class="font-['Gilroy-SemiBold'] text-[.7292vw] text-[#FFF] leading-none line-clamp-3">{{ locales.insufficient_level }}</p>
        </div>
        <div class="absolute flex flex-col items-center justify-center w-full h-[7.8125vw]">
            <div class="w-full h-[7.8125vw] absolute top-0 left-0 z-[2]" style="background: linear-gradient(180deg, rgba(16, 18, 17, 0.50) 0%, #101211 97.04%);"></div>
            <img :src="`nui://0r-houserobbery/web/build/houses/${location.image}.png`" alt="location" class="w-full h-full object-cover absolute top-0 left-0 z-[1]" draggable="false" />
        </div>
        <div class="w-full h-max px-[.625vw] pt-[.625vw] flex items-center justify-between relative z-[10]">
            <div class="w-[1.4583vw] h-[1.4583vw] flex items-center justify-center bg-[#FFF]/15 rounded-[.2083vw]">
                <img src="/house.svg" alt="house" class="w-[.8333vw] h-[.8333vw] object-contain" draggable="false" />
            </div>
        </div>
        <div class="w-full h-max px-[.625vw] pt-[.625vw] mb-[1.0417vw] flex flex-col items-start gap-y-[.9375vw] relative z-[10]">
            <div class="flex flex-col items-start">
                <p class="font-['Gilroy-Bold'] text-[.8333vw] text-[#FFF] leading-none line-clamp-1">{{ location.name }}</p>
                <p class="font-['Gilroy-SemiBold'] text-[.6771vw] text-[#FFF]/55 leading-none line-clamp-1">{{ location.description }}</p>
            </div>
            <div>
                <p class="font-['Gilroy-Bold'] text-[.625vw] text-[#FFF]/20"><span class="font-['Gilroy-SemiBold'] text-[#FFF]">{{ location.reward }} / 5000</span> {{ locales.exp_progress }}</p>
            </div>
        </div>
        <div class="w-full h-[.2083vw] flex items-center justify-start bg-[#FFF]/4 absolute bottom-0 left-0 z-[2]">
            <motion.div class="h-full bg-[#8DFFDE]" :initial="{ width: 0 }" :animate="{ width: location?.reward / 5000 * 100 }" :transition="{ duration: 0.3, delay: 0.7 + 0.1 * index}" :style="{ width: `${location?.reward / 5000 * 100}%` }"></motion.div>
        </div>
    </motion.div>
</template>
