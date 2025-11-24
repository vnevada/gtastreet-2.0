const { createApp, ref } = Vue
import { animate, scroll } from "https://cdn.jsdelivr.net/npm/motion@latest/+esm"

import config from '../../config.js';
import locales from '../../locales.js';
import keys from '../../keys.js';

const app = createApp({
   data() {
      return {
         config: config,
         showPressAnyKey: false,
         currentImage: 0,
         currentMusic: 0,
         currentMusicVolume: 50,
         loadProgress: 0,

         // Settings
         isDarkMode: false,
         isMuteMusicAtStart: false,
         hideEverything: false,

         currentUpdate: 0,
         currentRules: 0,
         currentStorie: 0,

         // Audio Players
         audioPlayer: null,
         isLocalAudio: true,
         userInteracted: false,
         musicStarted: false,
         playerSeconds: 0,
         playerDuration: 0,
         playerInterval: null,
         isPaused: false,

         show: null,

         keys: keys,
         interactionKeys: config.keyboards,
         currentSelectedKey: null,

         stories: {
            activeCategory: null,
            activeStory: null,
         },

         scroll_container:  null,

         locales: locales,
      }
   },
   methods: {
      messageHandler(event) {
         switch (event.data.eventName || event.data.customEvent) {
            case 'loadProgress':
               this.loadProgress = Math.floor(event.data.loadFraction * 100);
               break;
            case 'finishedLoading':
               console.log('Finished loading');
               this.show = null;

               this.showPressAnyKey = true;
               break;
            default:
               break;
         };
      },
      nativeKeyHandler(e) {
         if (!this.show) {
            if (e.key.toLowerCase() === "a") {
               this.config.background.isVideo = false;
               this.currentImage = (this.currentImage - 1 + config.background.images.length) % config.background.images.length;
            };

            if (e.key.toLowerCase() === "d") {
               this.config.background.isVideo = false;
               this.currentImage = (this.currentImage + 1) % config.background.images.length;
            }
            return;
         };

         if (e.key.replace(/[^a-zA-Z0-9]/g, '').length === 0) {
            this.keyHandler(e.code);
            return
         };
         this.keyHandler(e.key);
      },
      handleScroll(e) {
         if (this.$refs.scroll_container) {
            this.$refs.scroll_container.scrollLeft += e.deltaY;
         };
      },
      keyHandler(key) {
         this.interactionKeys.forEach(interactionKey => {
            if (interactionKey.key.toLowerCase() === key.toLowerCase()) {
               this.currentSelectedKey = interactionKey;
               return;
            }
         });
      },
      playerRandomMusic() {
         if (this.isMuteMusicAtStart) {
            this.isPaused = true;
            return;
         };
         const randomIndex = Math.floor(Math.random() * this.config.musics.length);
         this.currentMusic = randomIndex;

         const url = this.config.musics[this.currentMusic]?.url;
         if (!url) {
            return;
         }

         this.playMusic(url);
      },
      playMusic(url) {
         if (this.playerInterval) {
            clearInterval(this.playerInterval);
            this.playerInterval = null;
         };

         this.stopCurrentPlayer();

         this.isLocalAudio = true;
         this.audioPlayer = new Audio(url);
         this.audioPlayer.volume = this.currentMusicVolume / 100;
         this.playerSeconds = 0;
         this.isPaused = false;

         this.audioPlayer.addEventListener('timeupdate', () => {
            if (this.audioPlayer?.currentTime) {
               this.playerDuration = Math.floor(this.audioPlayer.duration);
               this.playerSeconds = Math.floor(this.audioPlayer.currentTime);
            };
         });

         this.audioPlayer.addEventListener('ended', () => {
            this.nextMusic();
         });

         try {
            this.audioPlayer.play();
         } catch (error) {
            console.error('Failed to play audio:', error);
            this.nextMusic();
         };
      },
      stopCurrentPlayer() {
         if (this.audioPlayer) {
            this.audioPlayer.pause();
            this.audioPlayer = null;
         }
      },
      toggleMusic() {
         if (this.audioPlayer) {
            if (this.audioPlayer.paused) {
               this.audioPlayer.play();
               this.isPaused = false;
            } else {
               this.audioPlayer.pause();
               this.isPaused = true;
            };
         };
      },
      nextMusic() {
         this.currentMusic = (this.currentMusic + 1) % this.config.musics.length;
         const url = this.config.musics[this.currentMusic]?.url;
         if (!url) return;

         this.playMusic(url);
      },
      prevMusic() {
         this.currentMusic = (this.currentMusic - 1 + this.config.musics.length) % this.config.musics.length;
         const url = this.config.musics[this.currentMusic]?.url;
         if (!url) return;

         this.playMusic(url);
      },
      updateVolume() {
         const volume = this.currentMusicVolume;

         if (this.audioPlayer) {
            this.audioPlayer.volume = volume / 100;
         };
      },
      async quitGame() {
         await fetch(`https://0r-advancedloading/quitGame`, {
            method: "POST",
            mode: "cors",
            cache: "no-cache",
            credentials: "same-origin",
            headers: {
               "Content-Type": "application/json"
            },
            redirect: "follow",
            referrerPolicy: "no-referrer",
            body: JSON.stringify({})
         });
      },
      showPage(page) {
         if (page === "") {
            const el = document.getElementById(this.show);
            if (el) {
               animate(el, { opacity: [1, 0] }, { duration: 0.3 }).finished.then(() => {
                  this.show = "";
                  this.currentSelectedKey = null;
               });
            } else {
               this.show = "";
               this.currentSelectedKey = null;
            }
            return;
         }

         this.show = page;
         this.$nextTick(() => {
            const el = document.getElementById(page);
            if (el) {
               animate(el, { opacity: [0, 1] }, { duration: 0.3 });
            }
         });
      },
      interactionKeyHas(key) {
         return this.interactionKeys.some(interactionKey => interactionKey.key === key);
      },
      toggleDarkMode() {
         const root = document.documentElement;
         root.classList.toggle('dark');
         localStorage.setItem('theme', root.classList.contains('dark') ? 'dark' : 'light');
         this.isDarkMode = root.classList.contains('dark');
      },
      toggleMuteMusic() {
         this.isMuteMusicAtStart = !this.isMuteMusicAtStart;

         localStorage.setItem('muteMusic', this.isMuteMusicAtStart.toString());
      },
      toggleHideEverything() {
         this.hideEverything = !this.hideEverything;

         localStorage.setItem('hideEverything', this.hideEverything.toString());
      },
      initSettings() {
         const savedTheme = localStorage.getItem('theme');
         if (savedTheme) {
            this.isDarkMode = savedTheme === 'dark';
            document.documentElement.classList.toggle('dark', this.isDarkMode);
         }

         const savedMuteMusic = localStorage.getItem('muteMusic');
         if (savedMuteMusic) {
            this.isMuteMusicAtStart = savedMuteMusic === 'true';
         }

         const savedHideEverything = localStorage.getItem('hideEverything');
         if (savedHideEverything) {
            this.hideEverything = savedHideEverything === 'true';
         }
      },
      changeStorieCategory(category) {
         if (this.stories.activeCategory === category) {
            this.stories.activeCategory = null;
         } else {
            this.stories.activeCategory = category;
         }
      },
      onPlayerReady(event) {
         event.target.playVideo();
      }
   },
   computed: {
      filteredStories() {
         if (!this.stories.activeCategory) return config.stories;

         return config.stories.filter(story => {
            return story.category.includes(this.stories.activeCategory);
         });
      }
   },
   watch: {
      currentMusicVolume() {
         this.updateVolume();
      },
   },
   mounted() {
      this.initSettings();

      window.addEventListener("message", this.messageHandler);
      window.addEventListener("keydown", this.nativeKeyHandler);

      // Start music playback
      this.playerRandomMusic();
   },
   beforeUnmount() {
      window.removeEventListener("message", this.messageHandler);
      window.removeEventListener("keydown", this.nativeKeyHandler);

   },
})

app.mount('#app');