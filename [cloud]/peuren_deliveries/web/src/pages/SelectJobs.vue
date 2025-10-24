<script setup>
import { ref, computed } from "vue";
import { fetchNui } from '../utils';
import { useGlobalState } from '../stores/globalStore';
import { useConfirm } from "primevue/useconfirm";
import locale from "../locale";
import Button from 'primevue/button';
import Tag from 'primevue/tag';
import ConfirmPopup from 'primevue/confirmpopup';
import 'primeicons/primeicons.css';  // Add this import

const globalState = useGlobalState();  
const pageData = useGlobalState().pageData.value; 
const confirm = useConfirm();
const groupId = pageData.current.groupId;
const JobSelector = ref(false); 
const JobType = ref("");

const Close = () => {
    // Modify close function to handle animation
    const container = document.querySelector('.select-jobs-container');
    container.classList.add('slide-out');
    setTimeout(() => {
        globalState.changeCurrentTab("start-job");
    }, 300);
}

const SelectJobType = (type) => {
    JobType.value = type;
    JobSelector.value = true;
}

const SelectJob = (event, job) => {
    confirm.require({
        target: event.currentTarget,
        message: locale('selectJobs', 'want_to_start_job'),
        icon: 'pi pi-exclamation-triangle',
        rejectClass: 'p-button-secondary p-button-outlined p-button-sm',
        acceptClass: 'p-button-success p-button-sm',
        rejectLabel: locale('jobStart', 'prompt_not'),
        acceptLabel: locale('jobStart', 'prompt_yes'),
        accept: () => {
            fetchNui('start-job', { id: groupId, job: job, type: JobType.value });
            Close();
        },
    });
};

const isJobAvailable = (stock) => {
    const data = globalState.pageData.value.stock[stock]
    if (!data) return false;

    if (JobType.value === 'pickup') {
        return data.amount < data.limit;
    } else {
        return data.amount > 0;
    }
};

// Add computed property for sorted jobs
const sortedJobs = computed(() => {
    if (!pageData?.jobs) return [];
    return Object.values(pageData.jobs).sort((a, b) => a.level - b.level);
});

// Add transition hooks
const onBeforeLeave = () => {};
const onLeave = (el, done) => {
    setTimeout(done, 300);
};
const onAfterLeave = () => {};
</script>

<template>
    <Transition 
        name="select-jobs"
        @before-leave="onBeforeLeave"
        @leave="onLeave"
        @after-leave="onAfterLeave">
        <div class="select-jobs-container">
            <div v-if="!JobSelector" class="jobs-wrapper">
                <div class="jobs-header">
                    <div class="header-content">
                        <div class="header-main">
                            <div class="title-icon">
                                <i class="pi pi-list"></i>
                            </div>
                            <div class="header-text">
                                <h3>{{ locale('selectJobs', 'header') }}</h3>
                                <span class="subtitle">{{ locale('selectJobs', 'subtitle') }}</span>
                            </div>
                        </div>
                        <Button @click="Close()" 
                                icon="pi pi-times" 
                                class="close-button"
                                severity="danger" 
                                text
                                rounded />
                    </div>
                </div>

                <div class="job-types-grid">
                    <div class="job-type-card" @click="SelectJobType('pickup')">
                        <div class="type-icon">
                            <i class="pi pi-box"></i>
                        </div>
                        <div class="type-content">
                            <h3>{{ locale('selectJobs', 'pickup.title') }}</h3>
                            <p>{{ locale('selectJobs', 'pickup.description') }}</p>
                            <Button icon="pi pi-arrow-right" 
                                    class="p-button-success" 
                                    text />
                        </div>
                    </div>

                    <div class="job-type-card" @click="SelectJobType('deliver')">
                        <div class="type-icon">
                            <i class="pi pi-truck"></i>
                        </div>
                        <div class="type-content">
                            <h3>{{ locale('selectJobs', 'delivery.title') }}</h3>
                            <p>{{ locale('selectJobs', 'delivery.description') }}</p>
                            <Button icon="pi pi-arrow-right" 
                                    class="p-button-success" 
                                    text />
                        </div>
                    </div>
                </div>
            </div>

            <div v-else class="jobs-wrapper">
                <div class="jobs-header">
                    <div class="header-content">
                        <div class="header-main">
                            <Button @click="JobSelector = false"
                                    icon="pi pi-arrow-left"
                                    text
                                    class="back-button" />
                            <div class="header-text">
                                <h3>{{ locale('selectJobs', 'select_job') }}</h3>
                            </div>
                        </div>
                        <Button @click="Close()" 
                                icon="pi pi-times" 
                                class="close-button"
                                severity="danger" 
                                text
                                rounded />
                    </div>
                </div>

                <div class="jobs-grid">
                    <div v-for="(job, index) in sortedJobs" 
                         :key="index" 
                         class="job-card"
                         :class="{ 
                            'locked': pageData.profile.rank.Level < job.level,
                            'unavailable': !isJobAvailable(job.stock)
                         }">
                        <div class="job-content">
                            <div class="job-main">
                                <div class="job-icon">
                                    <img :src="`https://cfx-nui-peuren_deliveries/web/dist/${job.icon}.png`" :alt="job.label">
                                    <i v-if="pageData.profile.rank.Level < job.level" 
                                       class="pi pi-lock lock-icon"></i>
                                </div>
                                <div class="job-details">
                                    <h3>{{ job.label }}</h3>
                                    <div class="job-tags">
                                        <Tag
                                             :severity="job.multiplayer ? 'success' : 'danger'"
                                             class="multiplayer-tag">
                                            <i class="pi pi-users"></i>
                                            {{ job.multiplayer ? locale('selectJobs', 'multiplayer') : locale('selectJobs', 'not_multiplayer') }}
                                        </Tag>
                                        <Tag v-if="!isJobAvailable(job.stock)"
                                             :severity="JobType.value === 'pickup' ? 'danger' : 'warning'"
                                             class="availability-tag">
                                            <i class="pi" :class="JobType.value === 'pickup' ? 'pi-inbox' : 'pi-box'"></i>
                                            {{ JobType.value === 'pickup' ? locale('selectJobs', 'stock_full') : locale('selectJobs', 'no_stock') }}
                                        </Tag>
                                        <Tag v-if="pageData.profile.rank.Level < job.level"
                                             severity="danger"
                                             >
                                            <i class="pi pi-star"></i>
                                            {{ locale('rank', 'required_level') }} {{ job.level }}
                                        </Tag>
                                    </div>
                                    <p>{{ job.description }}</p>
                                </div>
                            </div>
                            <Button v-if="pageData.profile.rank.Level >= job.level && isJobAvailable(job.stock)"
                                   @click="SelectJob($event, job.name)" 
                                   class="select-button">
                                <i class="pi pi-check"></i>
                                <span>{{ locale('selectJobs', 'select_job') }}</span>
                            </Button>
                        </div>
                    </div>
                </div>
            </div>
            <ConfirmPopup />
        </div>
    </Transition>
</template>

<style scoped lang="scss">
// Entry/exit animations
.select-jobs-enter-active,
.select-jobs-leave-active {
    transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
    will-change: transform, opacity;
}

.select-jobs-enter-from,
.select-jobs-leave-to {
    opacity: 0;
    transform: translateY(-1vh);
}

.select-jobs-container {
    display: flex;
    position: absolute;
    z-index: 1;
    padding: 2vh;
    width: 70vh;
    color: white;
    height: 45vh; // Reduced from 52vh
    min-height: 45vh; // Reduced from 52vh
    max-height: 45vh; // Reduced from 52vh
    filter: drop-shadow(0 0.2vh 0.5vh rgba(0, 0, 0, 0.2));
    transform: translateZ(0); // Hardware acceleration
    backface-visibility: hidden;

    &.slide-out {
        animation: slide-out 0.3s ease forwards;
    }

    .jobs-wrapper {
        flex: 1;
        background-color: rgb(32, 32, 32);
        border-radius: 0.8vh;
        display: flex;
        flex-direction: column;
        height: 100%;
        overflow: hidden;
        box-shadow: 0 0.5vh 2vh rgba(0, 0, 0, 0.25);

        .jobs-header {
            position: sticky;
            top: 0;
            z-index: 10;
            background-color: rgb(32, 32, 32);
            padding: 2vh;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            flex-shrink: 0;

            .header-content {
                display: flex;
                justify-content: space-between;
                align-items: center;
                gap: 2vh;

                .header-main {
                    display: flex;
                    align-items: center;
                    gap: 1.5vh;

                    .back-button {
                        color: rgb(87, 182, 87);
                        width: 4vh;
                        height: 4vh;
                    }

                    .title-icon {
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        width: 5vh;
                        height: 5vh;
                        background: rgba(87, 182, 87, 0.1);
                        border: 2px solid rgba(87, 182, 87, 0.2);
                        border-radius: 0.8vh;

                        i {
                            font-size: 2.2vh;
                            color: rgb(87, 182, 87);
                        }
                    }

                    .header-text {
                        display: flex;
                        flex-direction: column;
                        gap: 0.4vh;

                        h3 {
                            margin: 0;
                            font-size: 2vh;
                            font-weight: 600;
                        }

                        .subtitle {
                            font-size: 1.3vh;
                            color: rgba(255, 255, 255, 0.5);
                        }
                    }
                }

                .close-button {
                    width: 4vh;
                    height: 4vh;
                }
            }
        }

        .job-types-grid {
            display: flex;
            gap: 2vh;
            padding: 4vh 2vh; // Increased top/bottom padding from 2vh to 4vh
            justify-content: center;
            height: calc(100% - 8vh); // Adjust for header height

            .job-type-card {
                flex: 1;
                max-width: 35vh;
                height: 100%;
                min-height: 0;
                display: flex;
                flex-direction: column;
                background: rgba(255, 255, 255, 0.05);
                border-radius: 0.8vh;
                padding: 2vh;
                cursor: pointer;
                transition: all 0.2s ease;
                box-shadow: 0 0.2vh 1vh rgba(0, 0, 0, 0.2);

                &:hover {
                    background: rgba(255, 255, 255, 0.08);
                    transform: translateY(-0.2vh);
                    box-shadow: 0 0.5vh 1.5vh rgba(0, 0, 0, 0.3);

                    .type-icon {
                        border-color: rgb(87, 182, 87);
                    }
                }

                .type-icon {
                    flex-shrink: 0;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    width: 6vh; // Reduced from 8vh
                    height: 6vh; // Reduced from 8vh
                    background: rgba(87, 182, 87, 0.1);
                    border: 2px solid rgba(87, 182, 87, 0.2);
                    border-radius: 1vh;
                    margin: 0 auto 2vh;
                    transition: all 0.2s ease;

                    i {
                        font-size: 2.5vh; // Reduced from 3vh
                        color: rgb(87, 182, 87);
                    }
                }

                .type-content {
                    flex: 1;
                    display: flex;
                    flex-direction: column;
                    justify-content: space-between;
                    text-align: center;

                    h3 {
                        margin: 0 0 0.8vh; // Reduced from 1vh
                        font-size: 1.6vh; // Reduced from 1.8vh
                        font-weight: 600;
                    }

                    p {
                        margin: 0;
                        flex: 1;
                        font-size: 1.3vh;
                        color: rgba(255, 255, 255, 0.7);
                        line-height: 1.8vh;
                        overflow-y: auto;
                        padding-right: 0.5vh;

                        &::-webkit-scrollbar {
                            width: 0.4vh;
                        }

                        &::-webkit-scrollbar-track {
                            background: rgba(255, 255, 255, 0.05);
                            border-radius: 1vh;
                        }

                        &::-webkit-scrollbar-thumb {
                            background: rgba(87, 182, 87, 0.3);
                            border-radius: 1vh;
                        }
                    }

                    .p-button {
                        margin-top: 2vh;
                        width: 100%;
                        justify-content: center;
                        color: rgb(87, 182, 87);

                        &:hover {
                            background: rgba(87, 182, 87, 0.1);
                        }
                    }
                }
            }
        }

        .jobs-grid {
            flex: 1;
            overflow-y: auto;
            padding: 2vh;
            display: flex;
            flex-direction: column;
            gap: 1.5vh;

            &::-webkit-scrollbar {
                width: 0.4vh;
                height: 0.4vh;
            }

            &::-webkit-scrollbar-track {
                background: rgba(255, 255, 255, 0.05);
                border-radius: 1vh;
                margin: 0.2vh;
            }

            &::-webkit-scrollbar-thumb {
                background: rgba(87, 182, 87, 0.3);
                border-radius: 1vh;
                border: 1px solid rgba(87, 182, 87, 0.1);
                transition: all 0.2s ease;

                &:hover {
                    background: rgba(87, 182, 87, 0.5);
                    border-color: rgba(87, 182, 87, 0.2);
                }

                &:active {
                    background: rgba(87, 182, 87, 0.7);
                }
            }

            &::-webkit-scrollbar-corner {
                background: transparent;
            }

            .job-card {
                background: rgba(255, 255, 255, 0.05);
                border-radius: 0.8vh;
                transition: all 0.2s ease;

                &:not(.locked):hover {
                    background: rgba(255, 255, 255, 0.08);
                    transform: translateY(-0.2vh);
                }

                &.unavailable .job-content {
                    opacity: 0.7;
                    cursor: not-allowed;
                }

                &.locked {
                    opacity: 0.7;

                    .job-icon {
                        position: relative;

                        .lock-icon {
                            position: absolute;
                            bottom: -0.5vh;
                            right: -0.5vh;
                            font-size: 1.8vh;
                            color: rgb(220, 53, 69);
                            background: rgba(32, 32, 32, 0.9);
                            border-radius: 50%;
                            padding: 0.3vh;
                            width: 2.2vh;
                            height: 2.2vh;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                        }
                    }

                    .level-requirement {
                        margin-top: 1vh;
                        font-size: 1.2vh;
                        color: rgb(220, 53, 69);
                        display: flex;
                        align-items: center;
                        gap: 0.5vh;
                    }
                }

                .job-content {
                    padding: 1.5vh; // Reduced from 2vh
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    gap: 2vh;

                    .job-main {
                        display: flex;
                        gap: 2vh;
                        flex: 1;

                        .job-icon {
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            width: 6vh;
                            height: 6vh;
                            background: rgba(87, 182, 87, 0.1);
                            border: 1px solid rgba(87, 182, 87, 0.2);
                            border-radius: 0.8vh;
                            margin-bottom: 2vh;

                            img {
                                width: 3.5vh;
                                height: 3.5vh;
                                object-fit: contain;
                            }
                        }


                        .job-details {
                            flex: 1;
                            display: flex;
                            flex-direction: column;
                            gap: 1vh;

                            h3 {
                                margin: 0;
                                font-size: 1.6vh;
                                font-weight: 600;
                            }

                            .job-tags {
                                display: flex;
                                gap: 0.8vh;
                                flex-wrap: wrap;

                                .p-tag {
                                    font-size: 1.1vh;
                                    padding: 0.4vh 0.8vh;
                                    display: flex;
                                    align-items: center;
                                    gap: 0.5vh;
                                }

                                .level-tag {
                                    background: rgba(255, 193, 7, 0.1);
                                    color: rgb(255, 193, 7);
                                    border: 1px solid rgba(255, 193, 7, 0.2);

                                    i {
                                        font-size: 1.1vh;
                                    }
                                }
                            }

                            p {
                                margin: 0;
                                font-size: 1.3vh;
                                color: rgba(255, 255, 255, 0.7);
                                line-height: 1.8vh;
                            }
                        }
                    }

                    .select-button {
                        height: 4vh;
                        padding: 0 2vh;
                        background: rgb(87, 182, 87);
                        border: none;
                        border-radius: 0.6vh;
                        display: flex;
                        align-items: center;
                        gap: 1vh;
                        color: white;
                        transition: all 0.2s ease;

                        &:hover {
                            background: darken(rgb(87, 182, 87), 5%);
                            transform: translateY(-0.2vh);
                        }

                        i {
                            font-size: 1.4vh;
                        }

                        span {
                            font-size: 1.3vh;
                            font-weight: 600;
                        }
                    }
                }
            }
        }
    }
}

@keyframes slide-out {
    from {
        opacity: 1;
        transform: translateY(0);
    }
    to {
        opacity: 0;
        transform: translateY(2vh);
    }
}
</style>