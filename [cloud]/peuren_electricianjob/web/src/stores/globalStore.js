import { ref, watch } from 'vue';
import { createGlobalState } from '@vueuse/core';
import { fetchNui, isEnvBrowser } from '../utils';
import { setLocale } from '../locale';

export const useGlobalState = createGlobalState(() => {
        const visible = ref(null);
        const currentTab = ref("job");
        const pageData = ref({});
        const locale = ref({});
        const groups = ref({});
        const selectJobs = ref(false);
        const isTabletMode = ref(false);
        const alertData = ref([]);
        const { appReady } = window;

        const changeCurrentTab = (newTab) => {
            currentTab.value = newTab;
        };

        const fetchLocale = async () => {
            if (Object.keys(locale.value).length === 0) {
                try {
                    const data = await fetchNui('loadLocale');
                    setLocale(data);
                } catch (e) {
                    console.error('Failed to load locale', e);
                }
            }
        };

        window.addEventListener("message", async (event) => {
            await fetchLocale();
            
            if (event.data === 'componentsLoaded') {
                visible.value = true;
                isTabletMode.value = true;
                changeCurrentTab('tablet')
                return
            };
            
            if (event.data === 'parentReady') {
                visible.value = true;
                isTabletMode.value = true;
                changeCurrentTab('tablet')
                appReady();
                return
            };

            if (event.data.type == "visible") {
                visible.value = event.data.value;
                if (event.data.value) {
                    isTabletMode.value = false;
                }
            } else if (event.data.type == "pageData") {     
                pageData.value = event.data.value;
                if (pageData.value.page) changeCurrentTab(pageData.value.page);  
            } else if (event.data.type == "groups") {
                groups.value = event.data.value;
            } else if (event.data.action === 'updateTabletAlerts') {
                let data = event.data.data;
                if (data.type === 'updateTabletAlerts') {
                    alertData.value = data.data;
                }
            } else if (event.data.type === 'updateTabletAlerts') {
                alertData.value = event.data.data;
            }
        });

        window.addEventListener("keydown", (event) => {
            if (event.key == "Escape") {
                fetchNui("close");
            }
        })

        watch(visible, async (newVisible) => {
            if (newVisible && Object.keys(locale.value).length === 0) {
                await fetchLocale();
            }
        });

        return { visible, pageData, currentTab, changeCurrentTab, selectJobs, locale, groups, isTabletMode, alertData }
    }
);