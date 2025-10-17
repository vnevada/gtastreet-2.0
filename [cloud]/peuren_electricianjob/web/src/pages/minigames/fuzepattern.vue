<template>
    <div class="minigame-container">
        <div class="minigame-wrapper">
            <div class="minigame-header">
                <div class="header-content">
                    <div class="title-icon">
                        <i class="pi pi-bolt"></i>
                    </div>
                    <div class="header-text">
                        <h3>{{ locale('minigames', 'fuzepattern.title') }}</h3>
                        <span class="subtitle">{{ locale('minigames', 'fuzepattern.subtitle') }}</span>
                    </div>
                </div>
                <Button 
                    v-if="gameState === 'idle'"
                    icon="pi pi-times" 
                    class="close-button p-button-rounded p-button-text"
                    @click="fetchNui('closeMinigame', false)"
                    aria-label="Close"
                />
            </div>

            <div class="minigame-content">
                <div v-if="gameState === 'playing' || gameState === 'showing' || gameState === 'waiting'" class="game-area">
                    <div class="game-info">
                        <div class="info-item">
                            <i class="pi pi-check-circle"></i>
                            <span>{{ locale('minigames', 'fuzepattern.pattern_progress', { current: currentPattern, total: TOTAL_PATTERNS }) }}</span>
                        </div>
                        <div class="info-item">
                            <i class="pi pi-clock"></i>
                            <span>{{ Math.max(0, timeLeft) }}s</span>
                        </div>
                    </div>

                    <div class="fuses-grid">
                        <button
                            v-for="(fuse, index) in fuses"
                            :key="index"
                            :class="['fuse-button', { 'active': activeFuse === index, 'error': fuse.error }]"
                            :disabled="gameState !== 'waiting'"
                            @click="pressFuse(index)"
                        >
                            <div class="fuse-content">
                                <span class="fuse-number">{{ index + 1 }}</span>
                            </div>
                        </button>
                    </div>

                    <div class="progress-container">
                        <div class="progress-header">
                            <i class="pi pi-clock"></i>
                            <span>{{ locale('minigames', 'fuzepattern.time_remaining') }}</span>
                        </div>
                        <ProgressBar :value="smoothProgress" class="progress-bar">
                            {{ Math.max(0, timeLeft) }}s
                        </ProgressBar>
                    </div>
                </div>

                <div v-if="gameState === 'correct' || gameState === 'incorrect' || gameState === 'won'" class="result-message" :class="gameState">
                    <div class="result-content">
                        <div class="result-icon" :class="gameState === 'won' || gameState === 'correct' ? 'won' : 'incorrect'">
                            <i :class="resultIcon"></i>
                        </div>
                        <div class="result-text">
                            <h4>{{ resultTitle }}</h4>
                            <p>{{ resultDescription }}</p>
                        </div>
                    </div>
                </div>

                <div v-if="gameState === 'idle'" class="start-container">
                    <div class="start-info">
                        <div class="info-icon">
                            <i class="pi pi-info-circle"></i>
                        </div>
                        <div class="info-text">
                            <h3>{{ locale('minigames', 'fuzepattern.title') }}</h3>
                            <p>{{ locale('minigames', 'fuzepattern.description') }}</p>
                            <ul class="instruction-list">
                                <li><i class="pi pi-eye"></i> {{ locale('minigames', 'fuzepattern.instructions.watch') }}</li>
                                <li><i class="pi pi-align-justify"></i> {{ locale('minigames', 'fuzepattern.instructions.click') }}</li>
                                <li><i class="pi pi-clock"></i> {{ locale('minigames', 'fuzepattern.instructions.complete') }}</li>
                            </ul>
                        </div>
                    </div>
                    <Button class="start-button p-button-success" @click="startGame">
                        <i class="pi pi-play"></i>
                        <span>{{ locale('minigames', 'fuzepattern.start_button') }}</span>
                    </Button>
                </div>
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
}

.minigame-wrapper {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2vh;
    padding: 2vh;
    width: 65vh;
    min-width: 65vh;
    background-color: rgb(32, 32, 32);
    border-radius: 0.8vh;
    max-height: 52vh;
    overflow: hidden;
}

.minigame-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding-bottom: 1.5vh;
    margin-bottom: 1vh;
    width: 100%;
    border-bottom: 1px solid rgba(255, 255, 255, 0.1);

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

.header-content {
    display: flex;
    align-items: center;
    gap: 1.5vh;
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

.minigame-content {
    display: flex;
    flex-direction: column;
    gap: 2vh;
    width: 65vh;
    min-width: 65vh;
    background-color: rgb(32, 32, 32);
    border-radius: 0.8vh;
    max-height: 52vh;
    overflow: hidden;
    padding-left: 2vh;
    padding-right: 2vh;
}

.game-area {
    display: flex;
    flex-direction: column;
    gap: 2vh;
}

.game-info {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: rgba(255, 255, 255, 0.05);
    padding: 1.5vh;
    border-radius: 0.8vh;
}

.info-item {
    display: flex;
    align-items: center;
    gap: 1vh;
    font-size: 1.4vh;
    color: rgba(255, 255, 255, 0.8);

    i {
        color: rgb(87, 182, 87);
        font-size: 1.6vh;
    }
}

.fuses-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 1.5vh;
    align-items: center;
}

.fuse-button {
    display: flex;
    align-items: center;
    justify-content: center;
    height: 10vh;
    background: rgba(255, 255, 255, 0.05);
    border: 2px solid rgba(255, 255, 255, 0.1);
    border-radius: 0.8vh;
    cursor: pointer;
    transition: all 0.3s ease;
    position: relative;
    overflow: hidden;

    .fuse-content {
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: 0.5vh;

        i {
            font-size: 3vh;
            color: rgba(255, 255, 255, 0.3);
            transition: all 0.3s ease;
        }

        .fuse-number {
            font-size: 1.8vh;
            font-weight: 600;
            color: rgba(255, 255, 255, 0.4);
            transition: all 0.3s ease;
        }
    }

    &:hover:not(:disabled) {
        background: rgba(87, 182, 87, 0.1);
        border-color: rgba(87, 182, 87, 0.3);
        transform: translateY(-0.5vh);

        .fuse-content {
            i {
                color: rgb(87, 182, 87);
            }

            .fuse-number {
                color: rgb(87, 182, 87);
            }
        }
    }

    &:disabled {
        opacity: 0.6;
        cursor: not-allowed;
    }

    &.active {
        background: rgb(255, 193, 7);
        border-color: rgb(255, 193, 7);
        transform: scale(1.05);

        .fuse-content {
            i {
                color: white;
            }

            .fuse-number {
                color: white;
            }
        }
    }

    &.error {
        background: rgb(220, 53, 69);
        border-color: rgb(220, 53, 69);
        animation: shake 0.5s;

        .fuse-content {
            i {
                color: white;
            }

            .fuse-number {
                color: white;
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
            color: rgb(207, 157, 98);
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
            background: rgb(207, 157, 98);
            transition: width 0.1s linear;
        }

        :deep(.p-progressbar-label) {
            color: white;
            font-size: 1.2vh;
            font-weight: bold;
        }
    }
}

.result-message {
    display: flex;
    align-items: center;
    justify-content: center;
    flex: 1;
    background: rgba(255, 255, 255, 0.05);
    border-radius: 0.8vh;
    padding: 2vh;
}

.result-content {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2vh;
    text-align: center;
    max-width: 40vh;
}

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
    h4 {
        margin: 0 0 1vh 0;
        font-size: 2vh;
        font-weight: 600;
        color: white;
    }

    p {
        margin: 0;
        font-size: 1.4vh;
        color: rgba(255, 255, 255, 0.7);
        line-height: 1.6;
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


@keyframes shake {
    0%, 100% { transform: translateX(0); }
    25% { transform: translateX(-5px); }
    50% { transform: translateX(5px); }
    75% { transform: translateX(-5px); }
}

@media (max-width: 768px) {
    .fuses-grid {
        grid-template-columns: 1fr !important;
    }

    .game-info {
        flex-direction: column;
        gap: 1vh;
    }
}
</style>

<script setup>
import { ref, reactive, onUnmounted, computed } from 'vue';
import ProgressBar from 'primevue/progressbar';
import { useMinigameStore } from '../../stores/minigameStore';
import { fetchNui } from '../../utils';
import { locale } from '../../locale';

const minigameStore = useMinigameStore();
const FUSE_COUNT = 4;
const PATTERN_LENGTH = computed(() => minigameStore.fusePatternData.value?.patternLength || 3);
const TOTAL_PATTERNS = computed(() => minigameStore.fusePatternData.value?.patternsToComplete || 3);
const TIME_LIMIT = 15;

const gameState = ref('idle');
const currentPattern = ref(0);
const sequence = ref([]);
const playerInput = ref([]);
const activeFuse = ref(null);
const timeLeft = ref(TIME_LIMIT);
const progressPercent = ref(100);
const smoothProgress = ref(100);
let animationFrame = null;

const fuses = reactive(Array(FUSE_COUNT).fill(null).map(() => ({ error: false })));
const resultIcon = computed(() => {
    switch (gameState.value) {
        case 'correct': return 'pi pi-check-circle';
        case 'incorrect': return 'pi pi-times-circle';
        case 'won': return 'pi pi-check-circle';
        default: return 'pi pi-times-circle';
    }
});

const resultTitle = computed(() => {
    switch (gameState.value) {
        case 'correct': return locale('minigames', 'fuzepattern.results.correct.next_level');
        case 'incorrect': return locale('minigames', 'fuzepattern.results.incorrect');
        case 'won': return locale('minigames', 'fuzepattern.results.won');
        default: return '';
    }
});

const resultDescription = computed(() => {
    switch (gameState.value) {
        case 'correct': return locale('minigames', 'fuzepattern.results.correct.next_pattern', { pattern: currentPattern.value });
        case 'incorrect': return locale('minigames', 'fuzepattern.results.incorrect');
        case 'won': return locale('minigames', 'fuzepattern.results.won');
        default: return '';
    }
});

let showTimeout = null;
let inputTimeout = null;
let timerInterval = null;

function startGame() {
    resetGame();
    gameState.value = 'showing';
    currentPattern.value = 1;
    generateSequence();
    showSequence();
    startTimer();
}

function resetGame() {
    gameState.value = 'idle';
    currentPattern.value = 0;
    sequence.value = [];
    playerInput.value = [];
    activeFuse.value = null;
    timeLeft.value = TIME_LIMIT;
    progressPercent.value = 100;
    smoothProgress.value = 100;
    resetFuseErrors();
    clearAllTimers();
}

function updateSmoothProgress() {
    const target = (timeLeft.value / TIME_LIMIT) * 100;
    const diff = target - smoothProgress.value;
    
    if (Math.abs(diff) > 0.1) {
        smoothProgress.value += diff * 0.1;
        animationFrame = requestAnimationFrame(updateSmoothProgress);
    }
}

function generateSequence() {
    sequence.value = [];
    for (let i = 0; i < PATTERN_LENGTH.value; i++) {
        sequence.value.push(Math.floor(Math.random() * FUSE_COUNT));
    }
}

function showSequence() {
    let index = 0;
    gameState.value = 'showing';

    function nextFlash() {
        if (index < sequence.value.length && gameState.value === 'showing') {
            activeFuse.value = sequence.value[index];
            showTimeout = setTimeout(() => {
                activeFuse.value = null;
                showTimeout = setTimeout(() => {
                    index++;
                    nextFlash();
                }, 300);
            }, 600);
        } else if (gameState.value === 'showing') {
            gameState.value = 'waiting';
            playerInput.value = [];
        }
    }
    nextFlash();
}

function pressFuse(index) {
    if (gameState.value !== 'waiting') return;

    playerInput.value.push(index);
    activeFuse.value = index;

    setTimeout(() => {
        if (activeFuse.value === index) activeFuse.value = null;
    }, 200);

    const currentIndex = playerInput.value.length - 1;

    if (sequence.value[currentIndex] !== index) {
        fuses[index].error = true;
        gameState.value = 'incorrect';
        stopTimer();
        setTimeout(() => {
            closeMinigame();
        }, 2000);
    } else if (playerInput.value.length === sequence.value.length) {
        stopTimer();
        currentPattern.value++;
        
        if (currentPattern.value >= TOTAL_PATTERNS.value) {
            gameState.value = 'won';
            setTimeout(() => {
                closeMinigame();
            }, 2000);
        } else {
            gameState.value = 'correct';
            setTimeout(() => {
                gameState.value = 'showing';
                generateSequence();
                showSequence();
                startTimer();
            }, 1500);
        }
    }
}

function resetFuseErrors() {
    fuses.forEach(fuse => fuse.error = false);
}

function startTimer() {
    clearInterval(timerInterval);
    if (animationFrame) cancelAnimationFrame(animationFrame);
    timeLeft.value = TIME_LIMIT;
    progressPercent.value = 100;
    smoothProgress.value = 100;

    updateSmoothProgress();

    timerInterval = setInterval(() => {
        if (timeLeft.value > 0) {
            timeLeft.value--;
            progressPercent.value = (timeLeft.value / TIME_LIMIT) * 100;
            updateSmoothProgress();
        } else {
            stopTimer();
            if (gameState.value === 'waiting') {
                gameState.value = 'incorrect';
                setTimeout(() => {
                    closeMinigame();
                }, 2000);
            }
        }
    }, 1000);
}

function stopTimer() {
    clearInterval(timerInterval);
    if (animationFrame) cancelAnimationFrame(animationFrame);
    timerInterval = null;
    animationFrame = null;
}

function clearAllTimers() {
    clearTimeout(showTimeout);
    clearTimeout(inputTimeout);
    clearInterval(timerInterval);
    if (animationFrame) cancelAnimationFrame(animationFrame);
    showTimeout = null;
    inputTimeout = null;
    timerInterval = null;
    animationFrame = null;
}

function closeMinigame() {
    const success = gameState.value === 'won';
    fetchNui('closeMinigame', success);
}

onUnmounted(() => {
    clearAllTimers();
});
</script>