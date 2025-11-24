<script setup>
import nuiEvents from './utils/event'
import { onMounted } from 'vue';
import { DefaultData } from '@/stores/index'
import { storeToRefs } from 'pinia'
import { motion, AnimatePresence } from 'motion-v';

const StoreData = DefaultData();
const { state, page, shows, context, dui } = storeToRefs(StoreData);

import Navbar from './components/Navbar.vue';
import Nickname from './components/Nickname.vue';
import Teamlist from './components/Teamlist/Teamlist.vue';
import Chat from './components/Chat/Chat.vue';
import Locations from './components/Locations/Locations.vue';
import Invitation from './components/Invitation.vue';
import Tasks from './components/Tasks.vue';
import Noise from './components/Noise.vue';
import IncludeContext from './components/Context/IncludeContext.vue';
import ExternalContext from './components/Context/ExternalContext.vue';

onMounted(() => {
    window.addEventListener('keydown', (event) => {
        if (event.key === 'Escape') {
            if (context.value.include || context.value.external) {
                context.value.include = false;
                context.value.external = false;
                context.value.data = {};
            } else {
                StoreData.CloseUi();
            };
        };
    });

    nuiEvents();
});
</script>

<template>
    <div id="main" class="w-[100vw] h-[100vh] items-center justify-center overflow-hidden relative" style="display: none;">
        <div v-if="state == 'ui'" class="w-full h-full flex items-center justify-center">
            <AnimatePresence>
                <motion.div :initial="{ y: '100vh' }" :animate="{ y: 0 }" :exit="{ y: '100vh' }" :transition="{ duration: 0.5 }" v-if="page == 'menu'" class="flex flex-col items-center overflow-hidden relative w-[82.9583vw] h-[48.9583vw] bg-[#0c0e0d] px-[.4167vw] py-[.5208vw]">
                    <IncludeContext />
                    <Navbar />
                    <div class="w-full flex items-start justify-between gap-x-[.4167vw]">
                        <div>
                            <Nickname />
                            <Teamlist />
                            <Chat />
                        </div>
                        <div class="w-full">
                            <Locations />
                        </div>
                    </div>
                </motion.div>
                <motion.div v-else-if="page == 'invitation'" :initial="{ y: '100vh' }" :animate="{ y: 0 }" :exit="{ y: '100vh' }" :transition="{ duration: 1.0 }" class="absolute -translate-x-1/2 left-1/2 bottom-[5.2083vw]">
                    <Invitation />
                </motion.div>
                <motion.div v-else-if="page == 'tasks'" :initial="{ x: '-100vh' }" :animate="{ x: 0 }" :exit="{ x: '-100vh' }" :transition="{ duration: 1.0 }" class="absolute -translate-y-1/2 top-1/2 left-[2.3958vw]">
                    <Tasks />
                </motion.div>
                <motion.div v-if="shows.noise" :initial="{ y: '100vh' }" :animate="{ y: 0 }" :exit="{ y: '100vh' }" :transition="{ duration: 1.0 }" class="absolute -translate-x-1/2 left-1/2 bottom-[1.0417vw]">
                    <Noise />
                </motion.div>
                <motion.div :initial="{ opacity: 0 }" :animate="{ opacity: 1 }" :exit="{ opacity: 0 }"  :transition="{ duration: 0.3 }" v-if="context.external">
                    <ExternalContext />
                </motion.div>
            </AnimatePresence>
        </div>
        <div v-else-if="state == 'dui'" class="flex flex-col items-center justify-center bg-[#141414] w-full h-full">
            <div v-if="dui.passwordShow" class="flex flex-col items-center justify-center">
                <p class="text-[48px] font-['Gilroy-Bold'] text-[#FFF]">{{ dui.password.slice(0 ,2) }}</p>
                <p class="text-[48px] font-['Gilroy-Bold'] text-[#FFF]">{{ dui.password.slice(2, 4) }}</p>
                <p class="text-[48px] font-['Gilroy-Bold'] text-[#FFF]">{{ dui.password.slice(4, 6) }}</p>
            </div>
            <div v-else class="flex flex-col items-center justify-center w-full h-full gap-y-[2px]">
                <div class="w-1/2 h-[18px]" :class="dui.hereIndex == 9 ? 'bg-[#22c900]' : dui.defaultIndex == 9 ? 'bg-[#cc1800]' : 'bg-[#FFF]/20'"></div>
                <div class="w-1/2 h-[18px]" :class="dui.hereIndex == 8 ? 'bg-[#22c900]' : dui.defaultIndex == 8 ? 'bg-[#cc1800]' : 'bg-[#FFF]/20'"></div>
                <div class="w-1/2 h-[18px]" :class="dui.hereIndex == 7 ? 'bg-[#22c900]' : dui.defaultIndex == 7 ? 'bg-[#cc1800]' : 'bg-[#FFF]/20'"></div>
                <div class="w-1/2 h-[18px]" :class="dui.hereIndex == 6 ? 'bg-[#22c900]' : dui.defaultIndex == 6 ? 'bg-[#cc1800]' : 'bg-[#FFF]/20'"></div>
                <div class="w-1/2 h-[18px]" :class="dui.hereIndex == 5 ? 'bg-[#22c900]' : dui.defaultIndex == 5 ? 'bg-[#cc1800]' : 'bg-[#FFF]/20'"></div>
                <div class="w-1/2 h-[18px]" :class="dui.hereIndex == 4 ? 'bg-[#22c900]' : dui.defaultIndex == 4 ? 'bg-[#cc1800]' : 'bg-[#FFF]/20'"></div>
                <div class="w-1/2 h-[18px]" :class="dui.hereIndex == 3 ? 'bg-[#22c900]' : dui.defaultIndex == 3 ? 'bg-[#cc1800]' : 'bg-[#FFF]/20'"></div>
                <div class="w-1/2 h-[18px]" :class="dui.hereIndex == 2 ? 'bg-[#22c900]' : dui.defaultIndex == 2 ? 'bg-[#cc1800]' : 'bg-[#FFF]/20'"></div>
                <div class="w-1/2 h-[18px]" :class="dui.hereIndex == 1 ? 'bg-[#22c900]' : dui.defaultIndex == 1 ? 'bg-[#cc1800]' : 'bg-[#FFF]/20'"></div>
                <div class="w-1/2 h-[18px]" :class="dui.hereIndex == 0 ? 'bg-[#22c900]' : dui.defaultIndex == 0 ? 'bg-[#cc1800]' : 'bg-[#FFF]/20'"></div>
            </div>
        </div>
    </div>
</template>