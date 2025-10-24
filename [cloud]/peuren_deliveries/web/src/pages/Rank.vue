<script setup>
    import { computed } from "vue";
    import { useGlobalState } from '../stores/globalStore';    
    import ProgressBar from 'primevue/progressbar';
    import Tag from 'primevue/tag';
    import 'primeicons/primeicons.css';
    import locale from "../locale";

    const pageData = useGlobalState().pageData.value;

    // Add computed property for sorted jobs
    const sortedJobs = computed(() => {
        if (!pageData?.jobs) return [];
        return Object.values(pageData.jobs).sort((a, b) => a.level - b.level);
    });

</script>

<template>
    <div class="rank-container">
        <!-- Profile Card -->
        <div class="level-card">
            <div class="user-info">
                <div class="user-avatar">
                    <i class="pi pi-user"></i>
                </div>
                <div class="user-details">
                    <h3>{{ pageData.profile.name.full }}</h3>
                    <div class="xp-progress">
                        <div class="xp-text">
                            {{ pageData.profile.rank.XP }} / {{ pageData.profile.rank.Next }} XP
                        </div>
                        <ProgressBar :value="Math.ceil((pageData.profile.rank.XP / pageData.profile.rank.Next) * 100)" 
                                   class="rank-progress" />
                        <Tag severity="warning" class="level-tag">
                            <i class="pi pi-star"></i>
                            {{ locale('rank', 'level') + ' ' + pageData.profile.rank.Level }}
                        </Tag>
                    </div>
                </div>
            </div>
        </div>

        <!-- Jobs List -->
        <div class="jobs-wrapper">
            <div class="jobs-header">
                <div class="header-content">
                    <div class="header-main">
                        <div class="title-icon">
                            <i class="pi pi-briefcase"></i>
                        </div>
                        <div class="header-text">
                            <h3>{{ locale('rank', 'rank_unlockable_jobs_header') }}</h3>
                        </div>
                    </div>
                </div>
            </div>

            <div class="jobs-grid">
                <div v-for="(job, index) in sortedJobs" 
                     :key="index" 
                     class="job-card"
                     :class="{ 'locked': pageData.profile.rank.Level < job.level }">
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
                                    <Tag v-if="pageData.profile.rank.Level < job.level"
                                         severity="danger"
                                        class="tag">
                                        <i class="pi pi-star"></i>
                                        {{ locale('rank', 'required_level') }} {{ job.level }}
                                    </Tag>
                                </div>
                                <p>{{ job.description }}</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<style scoped lang="scss">
.rank-container {
    display: flex;
    flex-direction: column;
    gap: 2vh;
    padding: 2vh;
    height: 100%;
    width: 100%;
    color: white;

    .level-card {
        background-color: rgb(32, 32, 32);
        border-radius: 0.8vh;
        padding: 2vh;

        .user-info {
            display: flex;
            gap: 2vh;

            .user-avatar {
                display: flex;
                align-items: center;
                justify-content: center;
                width: 8vh;
                height: 8vh;
                background: rgba(87, 182, 87, 0.1);
                border: 2px solid rgba(87, 182, 87, 0.2);
                border-radius: 0.8vh;
                
                i {
                    font-size: 3.5vh;
                    color: rgb(87, 182, 87);
                }
            }

            .user-details {
                flex: 1;
                
                h3 {
                    margin: 0;
                    font-size: 2vh;
                    font-weight: 600;
                }

                .xp-progress {
                    margin-top: 1vh;
                    
                    .xp-text {
                        font-size: 1.3vh;
                        color: rgba(255, 255, 255, 0.7);
                        margin-bottom: 0.5vh;
                    }

                    .rank-progress {
                        margin-bottom: 1vh;
                        height: 1vh;
                        border-radius: 0.5vh;

                        :deep(.p-progressbar-value) {
                            background: rgb(87, 182, 87);
                        }
                    }

                    .level-tag {
                        gap: 0.5vh;
                        background: rgba(255, 193, 7, 0.1);
                        color: rgb(255, 193, 7);
                        border: 1px solid rgba(255, 193, 7, 0.2);
                        padding: 0.4vh 0.8vh;
                        font-size: 1.2vh;
                    }
                }
            }
        }
    }

    .jobs-wrapper {
        flex: 1;
        background-color: rgb(32, 32, 32);
        border-radius: 0.8vh;
        display: flex;
        flex-direction: column;
        overflow: hidden;

        .jobs-header {
            position: sticky;
            top: 0;
            z-index: 10;
            background-color: rgb(32, 32, 32);
            padding: 2vh;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            
            .header-content {
                .header-main {
                    display: flex;
                    align-items: center;
                    gap: 1.5vh;

                    .title-icon {
                        i {
                            font-size: 2.2vh;
                            color: rgb(87, 182, 87);
                        }
                    }

                    .header-text {
                        h3 {
                            margin: 0;
                            font-size: 2vh;
                            font-weight: 600;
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
                }
            }

            .job-card {
                background: rgba(255, 255, 255, 0.05);
                border-radius: 0.8vh;
                transition: all 0.2s ease;

                &:not(.locked):hover {
                    background: rgba(255, 255, 255, 0.08);
                    transform: translateY(-0.2vh);
                }

                &.locked {
                    opacity: 0.7;
                }

                .job-content {
                    padding: 1.5vh;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    gap: 2vh;

                    .job-main {
                        display: flex;
                        align-items: center;
                        gap: 2vh;

                        .job-icon {
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            width: 6vh;
                            height: 6vh;
                            background: rgba(87, 182, 87, 0.1);
                            border: 1px solid rgba(87, 182, 87, 0.2);
                            border-radius: 0.8vh;
                            margin-bottom: 0;
                            position: relative;

                            img {
                                width: 3.5vh;
                                height: 3.5vh;
                                object-fit: contain;
                            }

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

                        .job-details {
                            display: flex;
                            flex-direction: column;

                            h3 {
                                margin: 0 0 0.5vh 0;
                                font-size: 1.6vh;
                                font-weight: 600;
                                color: white;
                            }

                            .job-tags {
                                display: flex;
                                align-items: center;
                                gap: 1vh;
                                margin-bottom: 0.5vh;

                                .tag {
                                    padding: 0.4vh 0.8vh;
                                    font-size: 1.2vh;
                                    border-radius: 0.4vh;
                                    display: flex;
                                    align-items: center;
                                    gap: 0.5vh;

                                    i {
                                        font-size: 1.2vh;
                                    }
                                }

                                .level-tag {
                                    background: rgba(255, 193, 7, 0.1);
                                    color: rgb(255, 193, 7);
                                    border: 1px solid rgba(255, 193, 7, 0.2);
                                    padding: 0.4vh 0.8vh;
                                    font-size: 1.2vh;
                                    border-radius: 0.4vh;
                                    display: flex;
                                    align-items: center;
                                    gap: 0.5vh;

                                    i {
                                        font-size: 1.2vh;
                                    }
                                }
                            }

                            p {
                                margin: 0;
                                font-size: 1.3vh;
                                color: rgba(255, 255, 255, 0.7);
                                line-height: 1.8vh;
                                flex: 1;
                                display: -webkit-box;
                                -webkit-line-clamp: 3;
                                line-clamp: 3;
                                -webkit-box-orient: vertical;
                                overflow: hidden;
                            }
                        }
                    }
                }
            }
        }
    }
}
</style>