<script setup>
import { useGlobalState } from '../stores/globalStore';
import { onMounted, ref, computed } from 'vue';
import { fetchNui } from '../utils';
import { locale } from "../locale";

const globalState = useGlobalState();
const pageData = computed(() => globalState.pageData.value);
const isLoading = ref(true);
const skills = ref([]);

const getProgressSegments = (skill) => {
  const segments = 10;
  return Array.from({ length: segments }, (_, i) => {
    const segmentThreshold = (i + 1) * (100 / segments);
    return {
      index: i,
      filled: skill.progress >= segmentThreshold
    };
  });
};

const loadSkillsData = async () => {
    isLoading.value = true;
    try {
        const result = await fetchNui('getSkillsData');
        if (!result) return;

        if (typeof result === 'object' && !Array.isArray(result)) {
            skills.value = Object.entries(result).map(([title, skill]) => ({
                Title: title,
                ...skill
            }));
        } else {
            skills.value = result;
        }
    } catch (error) {
        console.error('Failed to load skills data:', error);
    } finally {
        setTimeout(() => {
            isLoading.value = false;
        }, 800);
    }
};

const skillsWithProgress = computed(() => {
  if (!Array.isArray(skills.value)) return [];
  return skills.value.map(skill => {
    const currentLevel = skill.Level;
    const currentXP = skill.XP || 0;
    const totalLevels = skill.Levels.length;
    
    let progress = 0;
    let xpForNext = 0;
    let currentLevelMinXP = 0;
    
    if (currentLevel >= totalLevels) {
      // Max level reached
      progress = 100;
    } else {
      // Find the XP range for current level progress
      const currentLevelData = skill.Levels[currentLevel - 1]; // Current level (0-indexed)
      const nextLevelData = skill.Levels[currentLevel]; // Next level (0-indexed)
      
      if (currentLevelData && nextLevelData) {
        currentLevelMinXP = currentLevelData.minXP || 0;
        const nextLevelMinXP = nextLevelData.minXP || 0;
        xpForNext = nextLevelMinXP;
        const xpRangeForLevel = nextLevelMinXP - currentLevelMinXP;
        const xpProgress = currentXP - currentLevelMinXP;
        
        progress = xpRangeForLevel > 0 ? (xpProgress / xpRangeForLevel) * 100 : 0;
      } else if (currentLevelData) {
        // Last level, show progress within current level
        currentLevelMinXP = currentLevelData.minXP || 0;
        const xpProgress = currentXP - currentLevelMinXP;
        progress = Math.min((xpProgress / 1000) * 100, 100); // Assume 1000 XP increments for max level
      }
    }
    
    return {
      ...skill,
      progress: Math.max(0, Math.min(100, Math.round(progress))),
      currentXP,
      xpForNext,
      currentLevelMinXP
    };
  });
});

onMounted(() => {
  loadSkillsData();
});
</script>

<template>
  <div class="skills-container">
    <div class="skills-wrapper">
      <div class="skills-header">
        <div class="header-content">
          <div class="header-main">
            <div class="title-icon">
              <i class="pi pi-chart-line"></i>
            </div>
            <div class="header-text">
              <h3>{{ locale('skills', 'title') || 'Electrician Skills' }}</h3>
              <span class="subtitle">{{ locale('skills', 'subtitle') || 'Improve your abilities through experience' }}</span>
            </div>
          </div>
        </div>
      </div>
      
      <div class="skills-content">
        <!-- Loading spinner -->
        <div v-if="isLoading" class="loading-container">
          <div class="loading-spinner"></div>
          <p class="loading-text">{{ locale('skills', 'loading') || 'Loading skills data...' }}</p>
        </div>

        <div v-else class="skills-grid">
          <div 
            v-for="(skill, key) in skillsWithProgress" 
            :key="key" 
            class="skill-card"
          >
            <div class="skill-icon">
              <i :class="skill.Icon"></i>
            </div>
            
            <div class="skill-info">
              <div class="skill-header">
                <h3>{{ skill.Title }}</h3>
              </div>
              
              <p class="skill-description">{{ skill.Description }}</p>
              
              <div class="skill-progress-container">
                <div class="gta-skill-bar">
                  <div 
                    v-for="segment in getProgressSegments(skill)" 
                    :key="segment.index"
                    class="skill-segment"
                    :class="{ 'filled': segment.filled }"
                  >
                  </div>
                </div>
                
                <div class="progress-text">
                  <span class="skill-level-text">{{ locale('skills', 'level') || 'Level' }} {{ skill.Level }}/{{ skill.Levels.length }}</span>
                  <span class="progress-xp" v-if="skill.Level < skill.Levels.length">{{ skill.currentXP }} / {{ skill.xpForNext }} XP</span>
                  <span class="progress-xp" v-else>{{ skill.currentXP }} XP (Max Level)</span>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped lang="scss">
.skills-container {
  display: flex;
  padding: 2vh;
  height: 100%;
  width: 100%;
  color: white;
  min-height: 52vh;
  max-height: 52vh;
}

.skills-wrapper {
  flex: 1;
  background-color: rgb(32, 32, 32);
  border-radius: 0.8vh;
  display: flex;
  flex-direction: column;
  overflow: hidden;
}

.skills-header {
  position: sticky;
  top: 0;
  z-index: 10;
  background-color: rgb(32, 32, 32);
  padding: 2vh;
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  border-radius: 0.8vh 0.8vh 0 0;
}

.header-content {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 2vh;
}

.header-main {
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

.skills-content {
  flex: 1;
  overflow-y: auto;
  padding: 2vh;
  padding-top: 1vh;
  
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
    
    &:hover {
      background: rgba(87, 182, 87, 0.5);
    }
  }
}

.skills-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 1.5vh;
}

.skill-card {
  display: flex;
  gap: 1.5vh;
  border-radius: 0.8vh;
  padding: 1.8vh;
  transition: all 0.2s ease;
  height: 15vh;
  position: relative;
  overflow: hidden;
  
  &:nth-child(odd) {
    background: rgba(255, 255, 255, 0.05);
  }
  
  &:nth-child(even) {
    background: rgba(255, 255, 255, 0.05);
  }
  
  // Left accent bar
  &::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    width: 0.3vh;
    height: 100%;
    opacity: 0.5;
    transition: all 0.2s ease;
  }
  
  
}



.skill-icon {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 4.5vh;
  height: 4.5vh;
  min-width: 4.5vh;
  background: rgba(40, 40, 45, 0.4);
  border-radius: 0.6vh;
  border: 1px solid rgba(255, 255, 255, 0.1);
  position: relative;
  overflow: hidden;
  
  &::after {
    content: '';
    position: absolute;
    bottom: 0;
    left: 0;
    width: 100%;
    height: 0.3vh;
    opacity: 0.8;
    transition: all 0.2s ease;
  }
  
  i {
    font-size: 1.8vh;
    transition: all 0.2s ease;
  }
}

// Green icon
.skill-card:nth-child(3n+1) .skill-icon {
  i {
    color: rgb(87, 182, 87);
  }
  &::after {
    background: rgb(87, 182, 87);
  }
}

// Blue icon
.skill-card:nth-child(3n+2) .skill-icon {
  i {
    color: rgb(70, 130, 180);
  }
  &::after {
    background: rgb(70, 130, 180);
  }
}

// Orange icon
.skill-card:nth-child(3n+3) .skill-icon {
  i {
    color: rgb(255, 165, 0);
  }
  &::after {
    background: rgb(255, 165, 0);
  }
}


.skill-info {
  flex: 1;
  display: flex;
  flex-direction: column;
}

.skill-header {
  margin-bottom: 1vh;
  
  h3 {
    font-size: 1.6vh;
    color: white;
    margin: 0;
    font-weight: 600;
  }
}

.skill-description {
  font-size: 1.2vh;
  color: rgb(180, 180, 180);
  margin-bottom: 1vh;
  line-height: 1.6vh;
  flex-grow: 1;
}

.skill-progress-container {
  margin-top: 1.5vh;
}

.gta-skill-bar {
  display: flex;
  gap: 0.3vh;
  height: 1.8vh;
  margin-bottom: 0.8vh;
}

.skill-segment {
  flex: 1;
  background-color: rgba(40, 40, 40, 0.8);
  border: 1px solid rgba(0, 0, 0, 0.2);
  position: relative;
  transition: all 0.2s ease;
  
  &:after {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: rgba(255, 255, 255, 0.05);
    opacity: 0;
  }
  
  &:hover:after {
    opacity: 1;
  }
}

.skill-segment.filled {
  &:before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 40%;
    background: rgba(255, 255, 255, 0.15);
  }
}

// Green segments
.skill-card:nth-child(3n+1) .skill-segment.filled {
  background-color: rgb(87, 182, 87);
  box-shadow: 0 0 0.4vh rgba(87, 182, 87, 0.4);
}

// Blue segments
.skill-card:nth-child(3n+2) .skill-segment.filled {
  background-color: rgb(70, 130, 180);
  box-shadow: 0 0 0.4vh rgba(70, 130, 180, 0.4);
}

// Orange segments
.skill-card:nth-child(3n+3) .skill-segment.filled {
  background-color: rgb(255, 165, 0);
  box-shadow: 0 0 0.4vh rgba(255, 165, 0, 0.4);
}

.progress-text {
  display: flex;
  justify-content: space-between;
  font-size: 1.1vh;
}

.skill-level-text {
  color: rgb(180, 180, 180);
}

// Green XP text
.skill-card:nth-child(3n+1) .progress-xp {
  color: rgb(87, 182, 87);
  font-weight: 600;
}

// Blue XP text
.skill-card:nth-child(3n+2) .progress-xp {
  color: rgb(70, 130, 180);
  font-weight: 600;
}

// Orange XP text
.skill-card:nth-child(3n+3) .progress-xp {
  color: rgb(255, 165, 0);
  font-weight: 600;
}

.loading-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  width: 100%;
  padding: 3vh;
}

.loading-spinner {
  width: 6vh;
  height: 6vh;
  border: 0.5vh solid rgba(87, 182, 87, 0.1);
  border-radius: 50%;
  border-top: 0.5vh solid rgb(87, 182, 87);
  animation: spin 1s linear infinite;
}

.loading-text {
  margin-top: 2vh;
  font-size: 1.4vh;
  color: rgba(255, 255, 255, 0.7);
  font-weight: 500;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

@media (max-width: 768px) {
  .skills-grid {
    grid-template-columns: 1fr !important;
  }
}
</style>
