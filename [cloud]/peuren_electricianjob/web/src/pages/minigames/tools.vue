<template>
    <div class="minigame-container">
        <div class="minigame-content">
            <div class="minigame-header">
                <div class="header-title">
                    <i class="pi pi-wrench"></i>
                    <h2>{{ locale('minigames', 'tools.title') }}</h2>
                </div>
                <Button 
                    v-if="status === 'idle'"
                    icon="pi pi-times" 
                    class="close-button p-button-rounded p-button-text"
                    @click="closeGame(false)"
                    aria-label="Close"
                />
            </div>
            
            <div v-if="status === 'playing' && isDataLoaded" class="game-area">
                <div class="task-card">
                    <div class="task-icon">
                        <i class="pi pi-info-circle"></i>
                    </div>
                    <div class="task-text">
                        <p>{{ currentTask.description }}</p>
                        <div class="task-meta">
                            <span class="meta-badge">
                                <i class="pi pi-check-square"></i>
                                {{ locale('minigames', 'tools.task_progress', { completed: tasksCompletedCount, total: TASKS_TO_COMPLETE }) }}
                            </span>
                        </div>
                    </div>
                </div>

                <div class="tools-grid">
                    <button 
                        v-for="tool in availableTools" 
                        :key="tool.id" 
                        class="tool-button"
                        :class="{ disabled: status !== 'playing' }"
                        @click="selectTool(tool)">
                        <div class="tool-content">
                            <div class="tool-icon">
                                <i :class="tool.icon"></i>
                            </div>
                            <span class="tool-name">{{ tool.name }}</span>
                        </div>
                    </button>
                </div>

                <div class="progress-container">
                    <div class="progress-header">
                        <i class="pi pi-clock"></i>
                        <span>{{ locale('minigames', 'tools.time_remaining') }}</span>
                    </div>
                    <ProgressBar :value="smoothProgress" class="progress-bar">
                        {{ Math.max(0, timer) }}s
                    </ProgressBar>
                </div>
            </div>

            <div v-if="status === 'correct' || status === 'incorrect' || status === 'time_up' || status === 'won'" 
                class="result-message" 
                :class="{ 
                    'won': status === 'won' || status === 'correct',
                    'incorrect': status === 'incorrect' || status === 'time_up'
                }">
                <div class="result-container">
                    <div class="result-icon" :class="status === 'won' || status === 'correct' ? 'won' : 'incorrect'">
                        <i class="pi" :class="getResultIcon()"></i>
                    </div>
                    <div class="result-text">
                        <h3>{{ getResultTitle() }}</h3>
                        <p>{{ getResultMessage() }}</p>
                    </div>
                    <Button 
                        v-if="status === 'incorrect' || status === 'time_up' || status === 'won'"
                        class="result-button"
                        :class="status === 'won' ? 'p-button-success' : 'p-button-danger'" 
                        @click="closeGame(status === 'won')">
                        <i class="pi" :class="status === 'won' ? 'pi-check' : 'pi-times'"></i>
                        <span>{{ status === 'won' ? locale('minigames', 'tools.complete_repair') : locale('minigames', 'tools.close') }}</span>
                    </Button>
                </div>
            </div>

            <div v-if="status === 'idle'" class="start-container">
                <div class="start-info">
                    <div class="info-icon">
                        <i class="pi pi-info-circle"></i>
                    </div>
                    <div class="info-text">
                        <h3>{{ locale('minigames', 'tools.title') }}</h3>
                        <p>{{ locale('minigames', 'tools.description') }}</p>
                        <ul class="instruction-list">
                            <li><i class="pi pi-file-o"></i> {{ locale('minigames', 'tools.instructions.read') }}</li>
                            <li><i class="pi pi-check-circle"></i> {{ locale('minigames', 'tools.instructions.select') }}</li>
                            <li><i class="pi pi-clock"></i> {{ locale('minigames', 'tools.instructions.complete') }}</li>
                        </ul>
                    </div>
                </div>
                <Button class="start-button p-button-success" @click="startGame">
                    <i class="pi pi-play"></i>
                    <span>{{ locale('minigames', 'tools.start_button') }}</span>
                </Button>
            </div>
        </div>
    </div>
</template>

<script setup>
import { ref, onUnmounted, computed } from 'vue';
import ProgressBar from 'primevue/progressbar';
import Button from 'primevue/button';
import { useMinigameStore } from '../../stores/minigameStore';
import { fetchNui } from '../../utils';
import { locale }from '../../locale';

const emit = defineEmits(['completed', 'failed', 'close']);
const minigameStore = useMinigameStore();
const toolsData = computed(() => {
    const data = minigameStore.toolsData.value || {
        tools: [],
        tasks: [],
        timePerTask: 30,
        tasksToComplete: 5
    };
    console.log('Wire Puzzle Data:', data);
    return data;
});

const TIME_PER_TASK = computed(() => toolsData.value.timePerTask || 30);
const TASKS_TO_COMPLETE = computed(() => toolsData.value.tasksToComplete || 5);
const ALL_TOOLS = computed(() => toolsData.value.tools);
const TASKS = computed(() => toolsData.value.tasks);

const isDataLoaded = computed(() => 
    Array.isArray(ALL_TOOLS.value) && 
    ALL_TOOLS.value.length > 0 && 
    Array.isArray(TASKS.value) && 
    TASKS.value.length > 0
);

const closeGame = (success = false) => {
    fetchNui("closeMinigame", success);
    stopTimer();
    emit('close');
}

const getResultIcon = () => {
    if (status.value === 'won' || status.value === 'correct') return 'pi-check';
    if (status.value === 'time_up') return 'pi-clock';
    return 'pi-times';
};

const getResultTitle = () => {
    if (status.value === 'won') return locale('minigames', 'tools.results.won.title');
    if (status.value === 'correct') return locale('minigames', 'tools.results.correct.title');
    if (status.value === 'time_up') return locale('minigames', 'tools.results.time_up.title');
    return locale('minigames', 'tools.results.incorrect.title');
};

const getResultMessage = () => {
    if (status.value === 'won') return locale('minigames', 'tools.results.won.message');
    if (status.value === 'correct') return locale('minigames', 'tools.results.correct.message', { tool: lastSelectedToolName.value });
    if (status.value === 'time_up') return locale('minigames', 'tools.results.time_up.message');
    return locale('minigames', 'tools.results.incorrect.message', { tool: correctToolName.value });
};

const currentTask = ref(null);
const availableTools = ref([]);
const status = ref('idle');
const timer = ref(0);
const tasksCompletedCount = ref(0);
const lastSelectedToolName = ref('');
const correctToolName = ref('');
let timerInterval = null;
let availableTaskPool = [];
const smoothProgress = ref(100);
let animationFrame = null;

function updateSmoothProgress() {
    const target = (timer.value / TIME_PER_TASK.value) * 100;
    const diff = target - smoothProgress.value;
    
    if (Math.abs(diff) > 0.1) {
        smoothProgress.value += diff * 0.1;
        animationFrame = requestAnimationFrame(updateSmoothProgress);
    } else {
        smoothProgress.value = target;
    }
}

function startGame() {
    if (!isDataLoaded.value) {
        console.error('Game data not properly loaded');
        return;
    }
    
    tasksCompletedCount.value = 0;
    availableTaskPool = [...TASKS.value];
    nextTask();
}

function nextTask() {
    if (tasksCompletedCount.value >= TASKS_TO_COMPLETE.value) {
        status.value = 'won';
        emit('completed');
        stopTimer();
        return;
    }

    if (!availableTaskPool.length) {
        availableTaskPool = [...TASKS.value];
    }

    const taskIndex = Math.floor(Math.random() * availableTaskPool.length);
    currentTask.value = availableTaskPool.splice(taskIndex, 1)[0];

    console.log('Selected task:', currentTask.value);

    if (!currentTask.value || typeof currentTask.value.id === 'undefined') {
        console.error('Invalid task data:', currentTask.value);
        status.value = 'incorrect';
        emit('failed', 'task_error');
        return;
    }

    console.log('Looking for tool with ID:', currentTask.value.id);
    console.log('Available tools:', ALL_TOOLS.value);

    const correctAnswer = ALL_TOOLS.value.find(t => {
        console.log('Comparing tool:', t);
        return t && typeof t.id !== 'undefined' && t.id === currentTask.value.id;
    });

    if (!correctAnswer) {
        console.error('Correct tool not found for ID:', currentTask.value.id);
        status.value = 'incorrect';
        emit('failed', 'tool_error');
        return;
    }

    correctToolName.value = correctAnswer.name || 'Unknown';
    const otherTools = ALL_TOOLS.value.filter(t => t && t.id !== currentTask.value.id);
    const shuffledOthers = shuffleArray(otherTools).slice(0, Math.min(3, otherTools.length));
    availableTools.value = shuffleArray([...shuffledOthers, correctAnswer]);

    status.value = 'playing';
    startTimer();
}

function selectTool(selectedTool) {
    if (status.value !== 'playing') return;

    stopTimer();
    lastSelectedToolName.value = selectedTool.name;

    if (selectedTool.id === currentTask.value.id) {
        status.value = 'correct';
        tasksCompletedCount.value++;
        setTimeout(nextTask, 1500);
    } else {
        status.value = 'incorrect';
        emit('failed', 'wrong_tool');
        clearInterval(timerInterval);
        if (animationFrame) {
            cancelAnimationFrame(animationFrame);
            animationFrame = null;
        }
    }
}

function startTimer() {
    clearInterval(timerInterval);
    timer.value = TIME_PER_TASK.value;
    smoothProgress.value = 100;
    
    timerInterval = setInterval(() => {
        timer.value--;
        if (animationFrame) cancelAnimationFrame(animationFrame);
        animationFrame = requestAnimationFrame(updateSmoothProgress);
        
        if (timer.value <= 0) {
            stopTimer();
            status.value = 'time_up';
            emit('failed', 'time_up');
        }
    }, 1000);
}

function stopTimer() {
    clearInterval(timerInterval);
    if (animationFrame) {
        cancelAnimationFrame(animationFrame);
        animationFrame = null;
    }
}

function shuffleArray(array) {
    for (let i = array.length - 1; i > 0; i--) {
        const j = Math.floor(Math.random() * (i + 1));
        [array[i], array[j]] = [array[j], array[i]];
    }
    return array;
}

onUnmounted(() => {
    stopTimer();
});
</script>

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
                            
                            i {
                                font-size: 1.1vh;
                            }
                        }
                    }
                }
            }

            .tools-grid {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 1.5vh;
                
                .tool-button {
                    height: 10vh;
                    background: rgba(255, 255, 255, 0.05);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    border-radius: 0.8vh;
                    cursor: pointer;
                    transition: all 0.3s ease;
                    padding: 0;
                    color: white;
                    
                    &:hover:not(.disabled) {
                        background: rgba(87, 182, 87, 0.2);
                        border-color: rgba(87, 182, 87, 0.3);
                        transform: translateY(-0.3vh);
                    }
                    
                    &:active:not(.disabled) {
                        transform: translateY(0);
                    }
                    
                    &.disabled {
                        opacity: 0.6;
                        cursor: not-allowed;
                    }
                    
                    .tool-content {
                        display: flex;
                        flex-direction: column;
                        align-items: center;
                        justify-content: center;
                        height: 100%;
                        gap: 1vh;
                        padding: 1vh;
                        
                        .tool-icon {
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            width: 4vh;
                            height: 4vh;
                            background: rgba(255, 255, 255, 0.1);
                            border-radius: 0.6vh;
                            
                            i {
                                font-size: 2vh;
                                color: rgb(200, 200, 200);
                            }
                        }
                        
                        .tool-name {
                            font-size: 1.4vh;
                            font-weight: 600;
                            text-align: center;
                            max-width: 100%;
                            overflow: hidden;
                            text-overflow: ellipsis;
                            white-space: nowrap;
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
</style>