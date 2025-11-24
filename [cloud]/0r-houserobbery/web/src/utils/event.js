import { DefaultData } from "@/stores/index";
import { FetchNUI } from "@/utils";
import { storeToRefs } from "pinia";

export default function () {
  const StoreData = DefaultData();
  const { state, page, shows, playerData, locales, teamList, dui, locations, chatMessages, tasks, noise, taskTimer } = storeToRefs(StoreData);

  window.addEventListener("message", async ({ data }) => {
    switch (data.action) {
      case 'openUi':
        state.value = 'ui';
        page.value = 'menu';
        shows.value.tasks = false;
        shows.value.noise = false;

        playerData.value = data.payload.playerData;
        teamList.value = data.payload.roomData.players;

        document.getElementById('main').style.display = 'flex';
        break;
      case 'sendInvite':
        if (document.getElementById('main').style.display === 'none') {
          document.getElementById('main').style.display = 'flex';
        };

        StoreData.InvitedTeam(data.payload);
        break;
      case 'receiveMessage':
        chatMessages.value.push(data.payload);

        setTimeout(() => {
          const chatContainer = document.querySelector("#messages");
          if (chatContainer) {
              chatContainer.scrollTop = chatContainer.scrollHeight;
          }
        }, 50);
        break;
      case 'refreshTeamList':
        teamList.value = data.payload;
        break;
      case 'showNoise':
        if (state.value === 'ui') {
          shows.value.noise = true;
        };
        break;
      case 'unshowNoise':
        if (state.value === 'ui') {
          shows.value.noise = false;
        };
        break;
      case 'noiseProgress':
        if (state.value === 'ui') {
          noise.value = data.payload;
        };
        break;
      case 'toggleDui':
        if (state.value !== 'dui') {
          dui.value = {
            defaultIndex: 0,
            hereIndex: -1,
            passwordShow: false,
            password: '',
            progress: 0,
          };

          state.value = 'dui';
          document.getElementById('main').style.display = 'flex';

          FetchNUI('duiReady', {});

          dui.value.defaultIndex = Math.random() * 9 | 0;
          dui.value.hereIndex = -1;

          const minigame = setInterval(() => {
            if (dui.value.hereIndex === -1) {
              dui.value.hereIndex += 1;
            } else if (dui.value.hereIndex < 9) {
              dui.value.hereIndex += 1;
            } else {
              dui.value.hereIndex = 0;
            }

            if (dui.value.passwordShow) {
              clearInterval(minigame);
              dui.value.hereIndex = dui.value.defaultIndex;
            }
          }, 300);
        }
        break;
      case 'minigameData':
        FetchNUI('minigameData', {
          defaultIndex: dui.value.defaultIndex,
          hereIndex: dui.value.hereIndex,
        });
        break;
      case 'randomColumn':
        dui.value.defaultIndex = Math.random() * 9 | 0;
        dui.value.hereIndex = -1;
        break;
      case 'showPassword':
        dui.value.passwordShow = true;
        dui.value.hereIndex = dui.value.defaultIndex;
        break;
      case 'duiProgress':
        dui.value.progress = data.payload;
        break;
      case 'duiPassword':
        dui.value.password = data.payload;
        break;
      case 'task':
        if (data.payload) {
          if (document.getElementById('main').style.display === 'none') {
            document.getElementById('main').style.display = 'flex';
          }

          state.value = 'ui';
          page.value = 'tasks';

          if (taskTimer.value) {
            clearInterval(taskTimer.value);
            taskTimer.value = null;
          }

          tasks.value = data.payload;

          taskTimer.value = setInterval(() => {
            if (tasks.value.time > 0) {
              tasks.value.time -= 1;
            } else {
              tasks.value.time = 0;

              FetchNUI('taskTimeExpired');
              clearInterval(taskTimer.value);
              taskTimer.value = null;
            }
          }, 1000);
        } else {
          page.value = false;
        }
        break;
      case 'showTask':
        if (document.getElementById('main').style.display === 'none') {
          document.getElementById('main').style.display = 'flex';
        };

        state.value = 'ui';
        page.value = 'tasks';

        if (tasks.value.time > 0 && !taskTimer.value) {
          taskTimer.value = setInterval(() => {
            if (tasks.value.time > 0) {
              tasks.value.time -= 1;
            } else {
              tasks.value.time = 0;

              FetchNUI('taskTimeExpired');
              clearInterval(taskTimer.value);
              taskTimer.value = null;
            }
          }, 1000);
        }
        break;
      case 'showDetailTask':
        if (page.value == 'tasks') {
          shows.value.tasks = !shows.value.tasks;
        }
        break;
      case 'taskList':
        if (page.value == 'tasks') {
          tasks.value.list = data.payload;
        }
        break;
      case 'setConfig':
        locations.value = data.payload.Locations;
        locales.value = data.payload.Locales;
        FetchNUI('nuiReady', {})
        break;
      case 'checkNui':
        FetchNUI('nuiChecked', {})
        break;
      default:
        break;
    }
  });
}