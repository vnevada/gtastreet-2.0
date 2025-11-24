<script setup>
    import { } from "vue";
    import { DefaultData } from "@/stores/index";
    import { storeToRefs } from "pinia";

    import Location from "./components/Location.vue";
    import Search from "./components/Search.vue";
    import Information from "./components/Information.vue";

    const StoreData = DefaultData();
    const { locations } = storeToRefs(StoreData);
</script>

<template>
    <div class="w-full h-full flex flex-col items-start gap-y-[.3125vw]">
        <Search />
        <div class="grid gap-[.4167vw] h-[29.5833vw] overflow-y-auto overflow-x-hidden pr-[.3125vw]" style="grid-template-columns: repeat(5, max-content);">
            <Location :data="locations" />
        </div>
        <Information />
    </div>
</template>
