import { defineStore } from "pinia";
import { FetchNUI } from "@/utils";
import { animate } from "motion-v";

export const DefaultData = defineStore("DefaultData", {
  state: () => ({
    state: "ui",
    page: false,
    shows: {
      tasks: false,
      noise: false,
    },
    playerData: {
      source: 1,
      photo: "https://r2.fivemanage.com/PRMGg8LOew8Wiszjkbwm3/IMG_8212.jpg",
      name: "No.1 Developer",
      xp: 6001,
    },
    inputs: {
      id: "",
      chat: "",
      search: "",
      username: "",
    },
    locales: {},
    teamList: [],
    locations: [
      {
        name: "Vespucci",
        photo: "https://r2.fivemanage.com/PRMGg8LOew8Wiszjkbwm3/IMG_8212.jpg",
        rewards: {
          money: 1000,
          xp: 1000,
        }
      },
    ],
    invitation: {
      source: 1,
      sender: 'No.1 Developer',
      photo: 'https://r2.fivemanage.com/PRMGg8LOew8Wiszjkbwm3/IMG_8212.jpg',
      message: 'Hello, world! Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
    },
    chatMessages: [],
    tasks: {
      time: 120,
      message: "Hello, world! Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt.",
      list: []
    },
    context: {
      include: false,
      external: false,
      data: {},
    },
    dui: {
      hereIndex: 0,
      defaultIndex: 9,
      passwordShow: false,
      password: "123456",
    },
    selectedLocation: null,
    noise: 0,
    taskTimer: null,
  }),
  actions: {
    // CloseUi()
    // @return {void} - No return value
    // @description - Closes the UI and sends a message to the server to close the UI
    CloseUi() {
      this.page = false;

      if (this.taskTimer) {
        clearInterval(this.taskTimer);
        this.taskTimer = null;
      };

      setTimeout(() => {
        FetchNUI("closeUi");
        this.state = false;
      }, 450);
    },
    // GetMyTeamData()
    // @return {object} - The player data
    // @description - Returns the player data
    GetMyTeamData() {
      const my = this.teamList.find((player) => player.source == this.playerData.source);

      return my ? my : this.playerData;
    },
    // GetLevel()
    // @param {number} xp - The experience points to convert
    // @return {number} - The level based on the experience points
    // @description - Converts experience points to the level based on the experience points
    GetLevel(xp) {
      const level = Math.floor(xp / 5000);

      return level;
    },
    // GetXP()
    // @param {number} xp - The experience points to convert
    // @return {number} - The current experience points after subtracting the level's experience points
    // @description - Converts experience points to the current experience points based on the level
    GetXP(xp) {
      const level = Math.floor(xp / 5000);
      const currentXp = xp - level * 5000;

      return currentXp;
    },
    // SendMessage()
    // @param {string} message - The message to send
    // @param {string} sender - The sender of the message
    // @param {string} time - The time the message was sent
    // @return {void} - No return value
    // @description - Sends a message to the server and updates the chat messages in the UI
    SendMessage() {
      if (this.inputs.chat == "" || !this.inputs.chat) return;

      const newMessage = {
        photo: this.playerData.photo,
        sender: this.playerData.name,
        xp: this.playerData.xp,
        message: this.inputs.chat,
        time: new Date().toLocaleTimeString([], {
          hour: "2-digit",
          minute: "2-digit",
        }),
      };

      FetchNUI("sendMessage", {
        newMessage: newMessage,
      });

      this.inputs.chat = "";
    },
    // InviteMember()
    // @return {void} - No return value
    // @description - Shows the invite box in the UI
    InviteMember() {
        this.context.data = {
            header : this.locales.invite_robbery_team,
            contents : [
                {
                    id: 1,
                    label: this.locales.invite_player,
                    type: 'text',
                },
                {
                    id: 2,
                    label: this.locales.player_id,
                    type: 'number',
                },
            ],
            buttons : [
                {
                    name: this.locales.cancel,
                    action: () => {
                        this.inputs.id = '';
                        this.context.include = false;
                    },
                },
                {
                    name: this.locales.invite,
                    action: () => {
                        FetchNUI('sendInvite', { playerId: this.inputs.id });
                        this.inputs.id = '';
                        this.context.include = false;
                    },
                },
            ],
        };

        this.context.include = true;
    },
    // LeaveTeam()
    // @return {void} - No return value
    // @description - Shows the invite box in the UI
    LeaveTeam() {
        this.context.data = {
            header : this.locales.leave_team,
            contents : [
                {
                  id: 1,
                  label: this.locales.leave_team_description,
                  type: 'text',
                },
            ],
            buttons : [
                {
                    name: this.locales.cancel,
                    action: () => {
                        this.context.include = false;
                    },
                },
                {
                    name: this.locales.leave,
                    action: () => {
                        FetchNUI('leaveTeam', {});
                        this.context.include = false;
                    },
                },
            ],
        };

        this.context.include = true;
    },
    // InvitedTeam(inviterData)
    // @param {object} inviterData - The data of the inviter
    // @param {string} inviterData.fullname - The full name of the inviter
    // @param {string} inviterData.fakename - The fake name of the inviter
    // @param {number} inviterData.source - The source ID of the inviter
    // @param {number} inviterData.id - The citizen ID of the inviter
    // @return {void} - No return value
    // @description - Shows the invited box in the UI
    InvitedTeam(inviterData) {
      this.state = "ui";
      this.page = "invitation";
      this.shows.tasks = false;
      this.shows.noise = false;

      this.invitation = {
        source: inviterData.source,
        sender: inviterData.name,
        photo: inviterData.photo,
        message: this.locales.invite_request_description.replace(
          "{name}",
          inviterData.name
        ),
        reject: () => {
          FetchNUI('declineInvite', { inviterData: inviterData });
          this.page = false;
        },
        accept: () => {
          FetchNUI('acceptInvite', { inviterData: inviterData });
          this.page = false;
        },
      }
    },
    // KickMember(playerData)
    // @param {object} playerData - The data of the player to be kicked
    // @param {string} playerData.id - The ID of the player
    // @param {string} playerData.source - The source of the player
    // @param {string} playerData.profilePhoto - The profile photo of the player
    // @param {string} playerData.fullname - The full name of the player
    // @param {string} playerData.fakename - The fake name of the player
    // @param {boolean} playerData.leader - Whether the player is a leader or not
    // @param {number} playerData.xp - The experience points of the player
    // @return {void} - No return value
    // @description - Shows the kick box in the UI
    KickMember(playerData) {
      if (this.playerData.source == playerData.source) {
          return;
      };

      const myData = this.GetMyTeamData();

      if (myData == undefined || myData == null) return;
      if (!myData.leader) return;

      this.context.data = {
          header: this.locales.kick_member,
          contents: [
              {
                  id: 1,
                  label: this.locales.kick_message.replace(
                    "{name}",
                    playerData.name
                  ),
                  type: 'text',
              },
          ],
          buttons: [
              {
                  name: this.locales.cancel,
                  action: () => {
                      this.context.include = false;
                  },
              },
              {
                  name: this.locales.kick,
                  action: () => {
                      FetchNUI('kickMember', playerData);
                      this.context.include = false;
                  },
              },
          ],
      };

      this.context.include = true;
    },
    // NumberOfCompletedTasks()
    // @return {number} - The number of completed tasks
    // @description - Returns the number of completed tasks
    NumberOfCompletedTasks() {
      return this.tasks.list.filter((task) => task.completed).length;
    },
    // NumberOfTotalTasks()
    // @return {number} - The total number of tasks
    // @description - Returns the total number of tasks
    NumberOfTotalTasks() {
      return this.tasks.list.length;
    },
    // RemainingTimeTasks()
    // @return {time} - The remaining time for the tasks
    // @description - Returns the remaining time for the tasks
    RemainingTimeTasks() {
      const time = this.tasks.time;
      const minutes = Math.floor(time / 60);
      const seconds = time % 60;

      return `${minutes}:${seconds < 10 ? "0" : ""}${seconds}`;
    },
    // SetNickname()
    // @return {void} - No return value
    // @description - Sets the nickname of the player
    SetNickname() {
      if (this.inputs.username == "" || !this.inputs.username) return;

      FetchNUI("setNickname", {
        nickname: this.inputs.username,
      });

      this.playerData.name = this.inputs.username;
      this.inputs.username = "";
    },
    // SelectLocation()
    // @param {object} location - The location to select
    // @description - Selects the location for the robbery
    SelectLocation(location) {
      if (this.selectedLocation == location.id) {
        this.selectedLocation = null;
        return;
      };

      const playerLevel = this.GetLevel(this.playerData.xp);
      const locationLevel = location.level;

      if (playerLevel < locationLevel) {
        return;
      };

      this.selectedLocation = location.id;
    },
    // StartHouseRobbery()
    // @return {void} - No return value
    // @description - Starts thehouse robbery
    StartHouseRobbery() {
      if (this.selectedLocation == null) return;

      const myData = this.GetMyTeamData();

      if (myData == undefined || myData == null) return;

      if (!myData.leader) return;

      this.context.data = {
        header: this.locales.select_car_type_title,
        contents: [
          {
            id: 1,
            label: this.locales.select_car_type_description,
            type: 'text',
          },
        ],
        buttons: [
          {
            name: this.locales.my_car,
            action: () => {
              FetchNUI('carType', 'myCar');
              FetchNUI('startRobbery', {
                  id: this.selectedLocation,
              });
              this.CloseUi();
              this.context.include = false;
            },
          },
          {
            name: this.locales.random_car,
            action: () => {
              FetchNUI('carType', 'randomCar');
              FetchNUI('startRobbery', {
                  id: this.selectedLocation,
              });
              this.CloseUi();
              this.context.include = false;
            },
          },
        ],
      };

      this.context.include = true;
    },
    // Market()
    // @return {void} - No return value
    // @description - Fetches the market data from the server
    Market() {
      FetchNUI('marketPlace', {})
    }
  },
});
