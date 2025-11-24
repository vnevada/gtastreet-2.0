<script setup>
    import { onMounted, ref } from "vue";
    import { DefaultData } from "@/stores/index";
    import { storeToRefs } from "pinia";
    import { motion } from "motion-v";

    const StoreData = DefaultData();
    const { locales, page, invitation } = storeToRefs(StoreData);

    const response = ref({
        accept: false,
        reject: false,
    });

    onMounted(() => {
        window.addEventListener('keydown', (event) => {
            if (page.value == 'invitation') {
                if (event.key.toUpperCase() === 'Y') {
                    response.value.reject = false;
                    response.value.accept = true;

                    setTimeout(() => {
                        invitation.value.accept();
                    }, 500);
                } else if (event.key.toUpperCase() === 'N') {
                    response.value.accept = false;
                    response.value.reject = true;

                    setTimeout(() => {
                        invitation.value.reject();
                    }, 500);
                };
            }
        });
    });
</script>

<template>
    <div class="w-[26.875vw] h-[9.4271vw] px-[.8333vw] py-[.7813vw] flex flex-col items-center justify-between bg-[#101211] relative overflow-hidden">
        <img src="/left-top-squares.png" alt="squares" class="absolute top-0 left-0 w-[17.6042vw] h-[7.1875vw] z-[1]" />
        <div class="flex items-center justify-between w-full h-[1.8229vw] relative z-[2]">
            <motion.div :initial="{ x: '-25%', opacity: 0 }" :animate="{ x: 0, opacity: 1 }" :transition="{ duration: 0.3, delay: 0.7 }" class="inline-flex px-[.4167vw] py-[.625vw] gap-x-[.5208vw] bg-[#8DFFDE]/6 rounded-[.3125vw]">
                <img src="/add-members.svg" alt="add-members" class="w-[.9896vw] h-[.5729vw] object-contain" />
                <p class="text-[#8DFFDE] font-['Gilroy-Bold'] text-[.7292vw] line-clamp-1 leading-none">{{ locales.invite_request }}</p>
            </motion.div>
            <motion.div :initial="{ x: '25%', opacity: 0 }" :animate="{ x: 0, opacity: 1 }" :transition="{ duration: 0.3, delay: 0.7 }" class="flex items-center w-max h-max gap-x-[.5208vw] px-[.3125vw] py-[.2604vw] rounded-[.1042vw] border-[.0521vw] border-solid border-[#FFF]/6">
                <img :src="invitation.photo" alt="invite-pp" class="w-[1.1458vw] h-[1.1458vw] rounded-[.2083vw] object-contain" />
                <p class="font-['Gilroy-Bold'] text-[.7292vw] text-[#FFF] leading-tight line-clamp-1">{{ invitation.sender }}</p>
            </motion.div>
        </div>
        <motion.div :initial="{ y: '25%', opacity: 0 }" :animate="{ y: 0, opacity: 1 }" :transition="{ duration: 0.3, delay: 0.7 }" class="flex flex-col items-center justify-between h-[5.3646vw] w-full relative z-[2]">
            <p class="font-['Gilroy-Regular'] text-[.6771vw] leading-tight line-clamp-4 max-w-[25.2083vw] text-[#FFF]/55">{{ invitation.message }}</p>
            <div class="flex items-center justify-between w-full h-max">
                <div class="flex items-center justify-center relative py-[.3646vw] rounded-[.1042vw] w-[12.2396vw] transition-colors duration-300 cursor-pointer group" :class="response.reject ? 'bg-[#ff5151]' : 'bg-[#ff5151]/6 hover:bg-[#ff5151]'" @click="invitation.reject()">
                    <div class="w-[1.25vw] h-[1.25vw] flex items-center justify-center p-[.3646vw] absolute left-[.3125vw] transition-colors duration-300" :class="response.reject ? 'bg-[#ff5151]' : 'bg-[#ff5151]/20 group-hover:bg-[#ff5151]'">
                        <p class="font-['Gilroy-Bold'] text-[.7292vw] leading-none line-clamp-1 transition-colors duration-300" :class="response.reject ? 'text-[#FFF]' : 'text-[#ff5151] group-hover:text-[#FFF]'">N</p>
                    </div>
                    <p class="font-['Gilroy-Bold'] text-[.7292vw] leading-tight line-clamp-1 transition-colors duration-300" :class="response.reject ? 'text-[#FFF]' : 'text-[#ff5151] group-hover:text-[#FFF]'">{{ locales.reject }}</p>
                </div>
                <div class="flex items-center justify-center relative py-[.3646vw] rounded-[.1042vw] w-[12.2396vw] transition-colors duration-300 cursor-pointer group" :class="response.accept ? 'bg-[#b3f25b]' : 'bg-[#b3f25b]/6 hover:bg-[#b3f25b]'" @click="invitation.accept()">
                    <div class="w-[1.25vw] h-[1.25vw] flex items-center justify-center p-[.3646vw] absolute left-[.3125vw] transition-colors duration-300" :class="response.accept ? 'bg-[#b3f25b]' : 'bg-[#b3f25b]/20 group-hover:bg-[#b3f25b]'">
                        <p class="font-['Gilroy-Bold'] text-[.7292vw] leading-none line-clamp-1 transition-colors duration-300" :class="response.accept ? 'text-[#171918]' : 'text-[#b3f25b] group-hover:text-[#171918]'">Y</p>
                    </div>
                    <p class="font-['Gilroy-Bold'] text-[.7292vw] leading-tight line-clamp-1 transition-colors duration-300" :class="response.accept ? 'text-[#171918]' : 'text-[#b3f25b] group-hover:text-[#171918]'">{{ locales.accept }}</p>
                </div>
            </div>
        </motion.div>
    </div>
</template>
