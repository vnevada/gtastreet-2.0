<template>
    <div class="minigame-container">
        <div class="minigame-content">
            <div class="minigame-header">
                <div class="header-title">
                    <i class="pi pi-bolt"></i>
                    <h2>{{ locale('minigames', 'cables.title') }}</h2>
                </div>
                <Button 
                    v-if="!cableScan.isRunning && !cableScan.gameOver && !cableScan.gameWon"
                    icon="pi pi-times" 
                    class="close-button p-button-rounded p-button-text"
                    @click="closeGame(false)"
                    aria-label="Close"
                />
            </div>
            
            <div v-if="cableScan.isRunning" class="game-area">
                <div class="task-card">
                    <div class="task-icon">
                        <i class="pi pi-info-circle"></i>
                    </div>
                    <div class="task-text">
                        <p>{{ locale('minigames', 'cables.task_description') }}</p>
                        <div class="task-meta">
                            <span class="meta-badge">{{ locale('minigames', 'cables.defects_found', { found: cableScan.defectsFound, total: cableScan.totalDefects }) }}</span>
                            <span class="meta-badge" :class="{'warning': cableScan.defectsMissed > 0}">
                                <i v-if="cableScan.defectsMissed > 0" class="pi pi-exclamation-triangle"></i>
                                {{ locale('minigames', 'cables.defects_missed', { missed: cableScan.defectsMissed, max: MAX_MISSED_DEFECTS }) }}
                            </span>
                        </div>
                    </div>
                </div>

                <div class="cable-scanner">
                    <div class="cable-track">
                        <div class="cable"></div>
                        <div 
                            v-for="defect in cableScan.visibleDefects" 
                            :key="defect.id"
                            class="defect"
                            :style="{ left: defect.position + '%', transform: `translateX(-50%) translateY(-50%)` }"
                            @click="scanDefect(defect.id)">
                            <div class="defect-inner"></div>
                        </div>
                        <div class="scanner-line" :style="{ left: SCANNER_POSITION + '%' }">
                            <div class="scanner-beam"></div>
                        </div>
                    </div>
                </div>

                <div class="progress-container">
                    <div class="progress-header">
                        <i class="pi pi-check-circle"></i>
                        <span>{{ locale('minigames', 'cables.inspection_progress') }}</span>
                    </div>
                    <ProgressBar :value="progress" class="progress-bar">
                        {{ Math.round(progress) }}%
                    </ProgressBar>
                </div>
            </div>

            <div v-if="cableScan.gameOver || cableScan.gameWon" 
                class="result-message" 
                :class="{ 
                    'won': cableScan.gameWon,
                    'incorrect': cableScan.gameOver
                }">
                <div class="result-container">
                    <div class="result-icon" :class="cableScan.gameWon ? 'won' : 'incorrect'">
                        <i class="pi" :class="cableScan.gameWon ? 'pi-check' : 'pi-times'"></i>
                    </div>
                    <div class="result-text">
                        <h3>{{ cableScan.gameWon ? locale('minigames', 'cables.results.won.title') : locale('minigames', 'cables.results.failed.title') }}</h3>
                        <p>{{ cableScan.gameWon ? locale('minigames', 'cables.results.won.message') : locale('minigames', 'cables.results.failed.message', { missed: cableScan.defectsMissed }) }}</p>
                    </div>
                    <Button 
                        class="result-button"
                        :class="cableScan.gameWon ? 'p-button-success' : 'p-button-danger'" 
                        @click="closeGame(cableScan.gameWon)">
                        <i class="pi" :class="cableScan.gameWon ? 'pi-check' : 'pi-times'"></i>
                        <span>{{ cableScan.gameWon ? locale('minigames', 'cables.complete_repair') : locale('minigames', 'cables.close') }}</span>
                    </Button>
                </div>
            </div>

            <div v-if="!cableScan.isRunning && !cableScan.gameOver && !cableScan.gameWon" class="start-container">
                <div class="start-info">
                    <div class="info-icon">
                        <i class="pi pi-info-circle"></i>
                    </div>
                    <div class="info-text">
                        <h3>{{ locale('minigames', 'cables.title') }}</h3>
                        <p>{{ locale('minigames', 'cables.description') }}</p>
                        <ul class="instruction-list">
                            <li><i class="pi pi-eye"></i> {{ locale('minigames', 'cables.instructions.watch') }}</li>
                            <li><i class="pi pi-check-square"></i> {{ locale('minigames', 'cables.instructions.click') }}</li>
                            <li><i class="pi pi-exclamation-triangle"></i> {{ locale('minigames', 'cables.instructions.miss', { max: MAX_MISSED_DEFECTS }) }}</li>
                        </ul>
                    </div>
                </div>
                <Button class="start-button p-button-success" @click="startCableScan">
                    <i class="pi pi-play"></i>
                    <span>{{ locale('minigames', 'cables.start_button') }}</span>
                </Button>
            </div>
        </div>
    </div>
</template>

<style scoped lang="scss">
.minigame-container {
    display: flex;
    justify-content: center;
    align-items: center;
    width: 100%;
    height: 100%;
    min-height: 52vh;
    max-height: 52vh;
    color: white;

    .minigame-content {
        display: flex;
        flex-direction: column;
        gap: 2vh;
        padding: 2vh;
        width: 65vh;
        min-width: 65vh;
        background-color: rgb(32, 32, 32);
        border-radius: 0.8vh;
        max-height: 52vh;
        overflow: hidden;

        .minigame-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-bottom: 1.5vh;
            margin-bottom: 1vh;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);

            .header-title {
                display: flex;
                align-items: center;
                gap: 1vh;

                i {
                    font-size: 2.2vh;
                    color: rgb(87, 182, 87);
                }

                h2 {
                    margin: 0;
                    font-size: 2vh;
                    font-weight: 600;
                }
            }

            .close-button {
                width: 3.5vh;
                height: 3.5vh;
                display: flex;
                align-items: center;
                justify-content: center;
                color: rgba(255, 255, 255, 0.6);
                transition: all 0.2s ease;
                padding: 0;
                
                &:hover {
                    background: rgba(255, 255, 255, 0.1);
                    color: white;
                    transform: translateY(-0.2vh);
                }
                
                &:active {
                    transform: translateY(0);
                }
                
                i {
                    font-size: 1.8vh;
                }
            }
        }

        .game-area {
            display: flex;
            flex-direction: column;
            gap: 2vh;

            .task-card {
                display: flex;
                align-items: center;
                gap: 1.5vh;
                padding: 1.5vh;
                background: rgba(255, 255, 255, 0.05);
                border-radius: 0.8vh;
                
                .task-icon {
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    width: 4vh;
                    height: 4vh;
                    background: rgba(87, 182, 87, 0.1);
                    border: 1px solid rgba(87, 182, 87, 0.2);
                    border-radius: 0.6vh;

                    i {
                        font-size: 1.8vh;
                        color: rgb(87, 182, 87);
                    }
                }
                
                .task-text {
                    flex: 1;
                    
                    p {
                        margin: 0;
                        font-size: 1.5vh;
                        font-weight: 600;
                    }
                    
                    .task-meta {
                        display: flex;
                        gap: 1vh;
                        margin-top: 0.5vh;
                        
                        .meta-badge {
                            display: inline-flex;
                            align-items: center;
                            padding: 0.4vh 1vh;
                            font-size: 1.2vh;
                            background: rgba(87, 182, 87, 0.1);
                            color: rgb(87, 182, 87);
                            border-radius: 2vh;
                            border: 1px solid rgba(87, 182, 87, 0.2);
                            gap: 0.5vh;
                            
                            &.warning {
                                background: rgba(255, 159, 67, 0.1);
                                color: rgb(255, 159, 67);
                                border-color: rgba(255, 159, 67, 0.2);
                            }
                            
                            i {
                                font-size: 1.1vh;
                            }
                        }
                    }
                }
            }

            .cable-scanner {
                position: relative;
                height: 15vh;
                background: rgba(17, 24, 39, 0.8);
                border-radius: 0.8vh;
                overflow: hidden;
                border: 1px solid rgba(255, 255, 255, 0.05);
                box-shadow: inset 0 0 20px rgba(0, 0, 0, 0.3);
                
                .cable-track {
                    position: relative;
                    height: 100%;
                    width: 100%;
                    
                    .cable {
                        position: absolute;
                        top: 50%;
                        left: 0;
                        height: 2.5vh;
                        background: linear-gradient(to bottom, 
                            rgba(107, 114, 128, 1) 0%, 
                            rgba(156, 163, 175, 1) 50%,
                            rgba(107, 114, 128, 1) 100%);
                        width: 100%;
                        transform: translateY(-50%);
                        box-shadow: 
                            inset 0 0.3vh 0.3vh rgba(0, 0, 0, 0.2),
                            0 0.2vh 0.4vh rgba(0, 0, 0, 0.2);
                        border-top: 1px solid rgba(255, 255, 255, 0.2);
                        border-bottom: 1px solid rgba(0, 0, 0, 0.3);
                    }

                    .defect {
                        position: absolute;
                        top: 50%;
                        width: 2vh;
                        height: 3.5vh;
                        cursor: pointer;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        will-change: transform;
                        transition: transform 0.1s linear;
                        
                        .defect-inner {
                            width: 1.8vh;
                            height: 3vh;
                            background: linear-gradient(135deg, 
                                rgb(239, 68, 68) 0%, 
                                rgb(185, 28, 28) 100%);
                            border-radius: 0.3vh;
                            box-shadow: 
                                0 0 0.8vh rgba(239, 68, 68, 0.8),
                                inset 0 0 0.4vh rgba(255, 255, 255, 0.4);
                            border: 1px solid rgba(255, 255, 255, 0.4);
                            transition: transform 0.1s ease;
                        }
                        
                        &:hover .defect-inner {
                            transform: scale(1.1);
                            box-shadow: 0 0 1.2vh rgba(239, 68, 68, 1);
                        }
                        
                        &:active .defect-inner {
                            transform: scale(0.9);
                        }
                    }

                    .scanner-line {
                        position: absolute;
                        top: 0;
                        bottom: 0;
                        width: 1.5vh;
                        background: rgba(239, 68, 68, 0.1);
                        transform: translateX(-50%);
                        border-left: 1px solid rgba(239, 68, 68, 0.4);
                        border-right: 1px solid rgba(239, 68, 68, 0.4);
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        
                        .scanner-beam {
                            width: 0.2vh;
                            height: 100%;
                            background-color: rgb(239, 68, 68);
                            box-shadow: 0 0 1.5vh rgb(239, 68, 68);
                            animation: pulse 1.5s infinite;
                        }
                    }
                }
            }

            .progress-container {
                display: flex;
                flex-direction: column;
                gap: 1vh;
                padding: 1.5vh;
                background: rgba(255, 255, 255, 0.05);
                border-radius: 0.8vh;
                
                .progress-header {
                    display: flex;
                    align-items: center;
                    gap: 1vh;
                    
                    i {
                        font-size: 1.4vh;
                        color: rgb(87, 182, 87);
                    }
                    
                    span {
                        font-size: 1.3vh;
                        color: rgb(200, 200, 200);
                    }
                }
                
                .progress-bar {
                    height: 2vh;
                    border-radius: 1vh;
                    background: rgba(255, 255, 255, 0.05);
                    overflow: hidden;

                    :deep(.p-progressbar-value) {
                        background: rgb(87, 182, 87);
                        transition: width 0.3s ease;
                    }

                    :deep(.p-progressbar-label) {
                        color: white;
                        font-size: 1.2vh;
                        font-weight: bold;
                    }
                }
            }
        }

        .result-message {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2vh;
            flex: 1;
            
            .result-container {
                display: flex;
                flex-direction: column;
                align-items: center;
                gap: 2vh;
                text-align: center;
                
                .result-icon {
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    width: 8vh;
                    height: 8vh;
                    border-radius: 50%;
                    
                    &.won {
                        background: rgba(87, 182, 87, 0.2);
                        border: 2px solid rgb(87, 182, 87);
                        
                        i {
                            color: rgb(87, 182, 87);
                        }
                    }
                    
                    &.incorrect {
                        background: rgba(187, 76, 72, 0.2);
                        border: 2px solid rgb(187, 76, 72);
                        
                        i {
                            color: rgb(187, 76, 72);
                        }
                    }
                    
                    i {
                        font-size: 3.5vh;
                    }
                }
                
                .result-text {
                    h3 {
                        margin: 0;
                        font-size: 2vh;
                        font-weight: 600;
                        margin-bottom: 0.5vh;
                    }
                    
                    p {
                        margin: 0;
                        font-size: 1.4vh;
                        color: rgb(200, 200, 200);
                    }
                }
                
                .result-button {
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    gap: 1vh;
                    padding: 0 2vh;
                    height: 4vh;
                    font-size: 1.4vh;
                    border-radius: 0.6vh;
                    transition: all 0.2s ease;
                    
                    &.p-button-success {
                        background: rgb(87, 182, 87);
                        border: none;
                        
                        &:hover {
                            background: darken(rgb(87, 182, 87), 5%);
                            transform: translateY(-0.2vh);
                            box-shadow: 0 0.4vh 0.8vh rgba(87, 182, 87, 0.3);
                        }
                    }
                    
                    &.p-button-danger {
                        background: rgb(187, 76, 72);
                        border: none;
                        
                        &:hover {
                            background: darken(rgb(187, 76, 72), 5%);
                            transform: translateY(-0.2vh);
                            box-shadow: 0 0.4vh 0.8vh rgba(187, 76, 72, 0.3);
                        }
                    }
                    
                    i {
                        font-size: 1.4vh;
                    }
                }
            }
        }

        .start-container {
            display: flex;
            flex-direction: column;
            gap: 2vh;
            flex: 1;
            
            .start-info {
                display: flex;
                gap: 2vh;
                padding: 2vh;
                background: rgba(255, 255, 255, 0.05);
                border-radius: 0.8vh;
                
                .info-icon {
                    display: flex;
                    align-items: flex-start;
                    justify-content: center;
                    margin-top: 0.5vh;
                    
                    i {
                        font-size: 2.5vh;
                        color: rgb(87, 182, 87);
                    }
                }
                
                .info-text {
                    flex: 1;
                    
                    h3 {
                        margin: 0;
                        font-size: 1.8vh;
                        font-weight: 600;
                        margin-bottom: 1vh;
                    }
                    
                    p {
                        margin: 0;
                        font-size: 1.4vh;
                        color: rgb(200, 200, 200);
                        line-height: 1.8vh;
                        margin-bottom: 1.5vh;
                    }
                    
                    .instruction-list {
                        padding: 0;
                        margin: 0;
                        list-style-type: none;
                        
                        li {
                            display: flex;
                            align-items: center;
                            gap: 1vh;
                            margin-bottom: 0.8vh;
                            font-size: 1.3vh;
                            color: rgb(200, 200, 200);
                            
                            i {
                                font-size: 1.3vh;
                                color: rgb(87, 182, 87);
                            }
                        }
                    }
                }
            }
            
            .start-button {
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 1vh;
                height: 5vh;
                font-size: 1.5vh;
                font-weight: 600;
                border-radius: 0.8vh;
                background: rgb(87, 182, 87);
                border: none;
                transition: all 0.2s ease;
                
                &:hover {
                    background: darken(rgb(87, 182, 87), 5%);
                    transform: translateY(-0.2vh);
                    box-shadow: 0 0.4vh 0.8vh rgba(87, 182, 87, 0.3);
                }
                
                i {
                    font-size: 1.6vh;
                }
            }
        }
    }
}

@keyframes pulse {
    0%, 100% { opacity: 0.6; }
    50% { opacity: 1; }
}
</style>

<script setup>

</script>