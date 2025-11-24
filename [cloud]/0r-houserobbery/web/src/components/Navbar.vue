<script setup>
  import { watch, ref, onMounted } from "vue";
  import { DefaultData } from "@/stores/index";
  import { storeToRefs } from "pinia";

  const StoreData = DefaultData();
  const { playerData, locales } = storeToRefs(StoreData);
</script>

<template>
    <div class="my-[1.0417vw] mt-[.5208vw] flex h-[2.5vw] w-full items-center justify-between pr-[.625vw] pl-[.9375vw]">
        <div class="flex items-center gap-x-[1.4063vw]">
            <div class="flex items-center gap-x-[.5729vw]">
                <img src="/logo.svg" alt="logo" class="h-[1.4583vw] w-[1.4583vw] drop-shadow-primary" draggable="false" />
                <div class="flex items-center">
                    <p class="font-['Gilroy-Bold'] text-[.7813vw] leading-none text-[#FFF] uppercase">{{ locales.house }}</p>
                    <p class="font-['Gilroy-Bold'] text-[.7813vw] leading-none text-[#8DFFDE] uppercase">{{ locales.robbery }}</p>
                </div>
            </div>
            <p class="line-clamp-2 max-w-[11.3542vw] font-['Gilroy-Medium'] text-[.6771vw] leading-none text-[#4C4E4D]">{{ locales.houserobbery_descriptiom }}</p>
        </div>
        <div class="flex items-center gap-x-[.2865vw]">
            <div class="flex h-[2.5vw] w-max cursor-pointer items-center gap-x-[.5208vw] rounded-[.3125vw] bg-[#171918] px-[.625vw] py-[.6771vw] transition-colors duration-300 hover:bg-[#191b1a]" @click="StoreData.Market();">
              <img src="/market.svg" alt="profile-photo" class="h-[1.1458vw] w-[1.1458vw] rounded-[.2083vw] object-contain"/>
              <p class="line-clamp-1 font-['Gilroy-Bold'] text-[.6771vw] leading-none text-[#FFF]">Market</p>
            </div>
            <div class="flex h-[2.5vw] w-max cursor-pointer items-center gap-x-[.5208vw] rounded-[.3125vw] bg-[#171918] px-[.625vw] py-[.6771vw] transition-colors duration-300 hover:bg-[#191b1a]">
              <img :src="playerData.photo" alt="profile-photo" class="h-[1.1458vw] w-[1.1458vw] rounded-[.2083vw] object-contain"/>
              <p class="line-clamp-1 font-['Gilroy-Bold'] text-[.6771vw] leading-none text-[#FFF]">{{ playerData.name }}</p>
            </div>
            <div class="flex h-[2.5vw] w-max items-center justify-between gap-x-[.5208vw] rounded-[.3125vw] border-[.0625vw] border-solid border-[#171918] bg-transparent px-[.7813vw] py-[1.0156vw]">
              <p class="line-clamp-1 font-['Gilroy-Bold'] text-[.6771vw] leading-none text-[#8DFFDE]">{{ StoreData.GetLevel(playerData.xp) }} {{ locales.lvl }}</p>
              <img src="/right-arrow.svg" alt="right-arrow" class="h-[.4167vw] w-[.2083vw]" draggable="false" />
              <p class="line-clamp-1 font-['Gilroy-Bold'] text-[.6771vw] leading-none text-[#FFF]/55">{{ StoreData.GetXP(playerData.xp) }} / 5000 XP</p>
            </div>
            <div class="flex h-[2.5vw] w-max cursor-pointer items-center gap-x-[.9896vw] rounded-[.3125vw] bg-[#ff5151]/15 px-[.8854vw] py-[.8333vw] transition-colors duration-300 hover:bg-[#ff5151]/25" @click="StoreData.CloseUi()">
              <p class="line-clamp-1 font-['Gilroy-Bold'] text-[.7292vw] leading-none text-[#FFF]">{{ locales.exit }}</p>
              <img src="/x.svg" alt="profile-photo" class="h-[.8333vw] w-[.8333vw] object-contain" draggable="false" />
            </div>
        </div>
    </div>
</template>
