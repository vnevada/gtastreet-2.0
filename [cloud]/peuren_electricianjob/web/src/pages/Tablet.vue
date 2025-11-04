<script setup>
import { ref, onMounted, onBeforeUnmount, computed, nextTick, watch } from "vue";
import ConfirmPopup from 'primevue/confirmpopup';
import ProgressSpinner from 'primevue/progressspinner';
import "leaflet/dist/leaflet.css";
import "../assets/map-popup.scss";
import L from "leaflet";
import { fetchNui } from "../utils";
import { useConfirm } from "primevue/useconfirm";
import { useToast } from "primevue/usetoast";
import { locale } from "../locale";
import { useGlobalState } from "../stores/globalStore";

const confirm = useConfirm();
const toast = useToast();
const map = ref(undefined);
const markers = ref([]);
const stateIcons = ref([]);
const activePopup = ref(null);
const selectedAlert = ref(null);
const isMovingToZone = ref(false);
const popupPosition = ref(null);
const previousZoom = ref(4);

const globalState = useGlobalState();

const handleEscKeyPress = (event) => {
  if (event.key === 'Escape') {
    event.preventDefault();
    event.stopPropagation();
    
    if (activePopup.value) {
      closePopup();
    } else {
      fetchNui("close");
    }
    return false;
  }
};

document.addEventListener('keydown', handleEscKeyPress, true);

onBeforeUnmount(() => {
  document.removeEventListener('keydown', handleEscKeyPress, true);
  if (jobUpdateInterval) {
    clearInterval(jobUpdateInterval);
  }
});

const jobData = ref(null);

const groupStats = ref({
    completed: 0,
    earnings: 0,
});

const filteredCalls = computed(() => {
  if (!globalState.alertData.value?.locations) return [];
  return globalState.alertData.value.locations.filter(call => call.down && !call.taken);
});

const createCustomMarker = (zone, latlng) => {
  const html = `
    <div class="custom-marker">
      <div class="marker-icon">
        <i class="${zone.down ? 'pi pi-wrench' : 'pi pi-bolt' }"></i>
      </div>
      <div class="marker-point"></div>
    </div>
  `;

  const icon = L.divIcon({
    html: html,
    className: 'custom-marker-container',
    iconSize: [40, 40],
    iconAnchor: [20, 40]
  });

  return L.marker(latlng, { icon });
};

const updateMapMarkers = (locations) => {
  if (!map.value) return;

  markers.value.forEach(marker => marker.remove());
  markers.value = [];
  stateIcons.value.forEach(icon => icon.remove());
  stateIcons.value = [];
  if (map.value._polygons) {
    map.value._polygons.forEach(polygon => polygon.remove());
    map.value._polygons = [];
  } else {
    map.value._polygons = [];
  }
  
  if (selectedAlert.value && !jobData.value) {
    locations = [selectedAlert.value];
  } else if (jobData.value) {
    const currentJob = jobData.value;
    if (Array.isArray(locations) && locations.length > 1) {
      locations = [currentJob];
    }
    
    if (currentJob.id && (!currentJob.poly || currentJob.poly.length < 3)) {
      const completeJobData = globalState.alertData.value?.locations?.find(loc => loc.id === currentJob.id);
      if (completeJobData && completeJobData.poly && completeJobData.poly.length >= 3) {
        locations = [{ ...currentJob, poly: completeJobData.poly }];
      }
    }
  }

  function latlngToGTA(latlng) {
    if (!Array.isArray(latlng)) return L.latLng(-5525, 3755);
    let lng = latlng[0] * 0.66 + 3755;
    let lat = latlng[1] * 0.66 + -5525;
    return L.latLng(lat, lng);
  }

  if (Array.isArray(locations)) {
    locations.forEach((zone) => {
      if (!zone) {
        console.log('Invalid zone data:', zone);
        return;
      }

      if (Array.isArray(zone.poly) && zone.poly.length > 2) {
        try {
          const polyPoints = zone.poly.map(latlng => latlngToGTA(latlng));
          let polyColor = '#57b657';
          let iconClass = 'pi pi-check-circle';
          let iconColor = '#57b657';

          if (zone.down && !zone.taken) {
            polyColor = '#d9534f';
            iconClass = 'pi pi-times-circle';
            iconColor = '#d9534f';
          } 

          if (zone.taken) {
            polyColor = '#ffc107';
            iconClass = 'pi pi-exclamation-triangle';
            iconColor = '#ffc107';
          }
          
          const polygon = L.polygon(polyPoints, {
            color: polyColor,
            fillColor: polyColor,
            fillOpacity: 0.5,
            weight: 2,
            id: zone.id
          })
            .addTo(map.value)
            .on("click", (e) => {
              if (activePopup.value) {
                map.value.closePopup(activePopup.value);
              }
              isMovingToZone.value = true;
              
              const originalCenter = e.target.getBounds().getCenter();
              
              const mapContainer = document.getElementById('map');
              const offsetX = mapContainer ? (mapContainer.clientWidth * 0.15) : 0;
              const offsetPoint = map.value.containerPointToLatLng(
                map.value.latLngToContainerPoint(originalCenter).add([offsetX, 0])
              );
              
              previousZoom.value = map.value.getZoom();
              
              map.value.setView(offsetPoint, Math.min(previousZoom.value + 1, map.value.getMaxZoom()), {
                pan: {
                  animate: true,
                  duration: 0.3,
                  easeLinearity: 0.2
                },
                zoom: {
                  animate: true
                }
              });
              
              setTimeout(() => {
                createZonePopup(zone, center);
                isMovingToZone.value = false;
              }, 350);
            });
          map.value._polygons.push(polygon);

          const bounds = polygon.getBounds();
          const center = bounds.getCenter();
          const html = `
            <div style=\"display:flex;align-items:center;justify-content:center;width:32px;height:32px;background:rgba(0,0,0,0.7);border-radius:50%;border:2px solid ${iconColor};\">
              <i class=\"${iconClass}\" style=\"font-size:22px;color:${iconColor};\"></i>
            </div>
          `;
          const stateIcon = L.divIcon({
            html,
            className: 'zone-state-icon',
            iconSize: [32, 32],
            iconAnchor: [16, 16]
          });
          stateIcons.value.push(L.marker(center, { icon: stateIcon, interactive: false }).addTo(map.value));
        } catch (error) {
          console.error('Error creating polygon:', error, zone);
        }
      }

      if (!jobData.value && zone.uiPos && Array.isArray(zone.uiPos)) {
        try {
          const markerPos = latlngToGTA(zone.uiPos[0]);
          const marker = createCustomMarker(zone, markerPos)
            .addTo(map.value)
            .on("click", (e) => {
              const clickedUpgrade = e.target;
              if (activePopup.value) {
                map.value.closePopup(activePopup.value);
              }
              isMovingToZone.value = true;
              
              previousZoom.value = map.value.getZoom();
              
              const mapContainer = document.getElementById('map');
              const offsetX = mapContainer ? (mapContainer.clientWidth * 0.15) : 0;
              const offsetPoint = map.value.containerPointToLatLng(
                map.value.latLngToContainerPoint(markerPos).add([offsetX, 0])
              );
              
              map.value.setView(offsetPoint, Math.min(previousZoom.value + 1, map.value.getMaxZoom()), {
                pan: {
                  animate: true,
                  duration: 0.3,
                  easeLinearity: 0.2
                },
                zoom: {
                  animate: true
                }
              });
              
              const call = globalState.alertData.value.locations.find(
                location => location.street === clickedUpgrade.options.title.replace('alert', '')
              );
              
              setTimeout(() => {
                if (call) {
                  createZonePopup(call, markerPos);
                }
                isMovingToZone.value = false;
              }, 350);
            });
          marker.options.title = "alert" + (zone.street || 'Unknown');
          markers.value.push(marker);
        } catch (error) {
          console.error('Error creating marker:', error, zone);
        }
      }
    });
  }
};

const acceptCall = (event, callId) => {
    confirm.require({
      target: event.currentTarget,
      message: locale("tablet", "accept_call_confirm"),
      icon: "pi pi-exclamation-triangle",
      acceptClass: 'p-button-sm',
      rejectClass: 'p-button-secondary p-button-outlined p-button-sm',
      acceptLabel: locale("tablet", "yes"),
      rejectLabel: locale("tablet", "no"),
      position: 'left',
      accept: async () => {
          const result = await fetchNui("takeCall", callId);
          if (!result) return;

          jobData.value = result;
          selectedAlert.value = null;
          
          const completeCallData = globalState.alertData.value?.locations?.find(call => call.id === callId) || result;
          
          updateMapMarkers([completeCallData]);
          closePopup();
      }
  })
};

const cancelJob = (event) => {
  confirm.require({
    target: event.currentTarget,
    message: locale("tablet", "cancel_job_confirm"),
    icon: "pi pi-exclamation-triangle",
    acceptClass: 'p-button-danger p-button-sm',
    rejectClass: 'p-button-secondary p-button-outlined p-button-sm',
    acceptLabel: locale("tablet", "yes"),
    rejectLabel: locale("tablet", "no"),
    accept: async () => {
      const result = await fetchNui("cancelCall");
      if (!result) return;

      jobData.value = null;
      updateMapMarkers(globalState.alertData.value.locations);
    },
  });
};

function latlngToGTA(latlng) {
  if (!Array.isArray(latlng)) return L.latLng(-5525, 3755);
  let lng = latlng[0] * 0.66 + 3755;
  let lat = latlng[1] * 0.66 + -5525;
  return L.latLng(lat, lng);
}

const setupLeafletMap = () => {
  const crs = L.CRS.Simple;

  crs.scale = function (zoom) {
    return Math.pow(2, zoom) / Math.pow(2, 3) * 0.25;
  };

  const AtlasStyle = L.tileLayer("./styleAtlas/{z}/{x}/{y}.png", {
    minZoom: 0,
    maxZoom: 5,
    noWrap: true,
    tms: true,
    id: "styleAtlas map",
  });

  map.value = L.map("map", {
    maxZoom: 5,
    minZoom: 3,
    layers: [AtlasStyle],
    crs: crs,
    center: [-5525, 3755],
    zoom: 4,
    attributionControl: false,
    zoomControl: false,
    maxBounds: L.latLngBounds([[-8192, 0], [0, 8192]]),
    preferCanvas: true,
  });

  map.value.on('click', (e) => {
    if (e.originalEvent && !e.originalEvent._stopped) {
      if (activePopup.value) {
        closePopup();
      }
    }
  });

  if (globalState.alertData.value?.pos && Array.isArray(globalState.alertData.value.pos)) {
    const bounds = L.latLngBounds([latlngToGTA(globalState.alertData.value.pos)]);
    map.value.fitBounds(bounds);
  }

  map.value.whenReady(() => {
    mapLoaded.value = true;
    if (jobData.value) {
      updateMapMarkers([jobData.value]);
    } else if (globalState.alertData.value?.locations) {
      updateMapMarkers(globalState.alertData.value.locations);
    }
  });
};

const loading = ref(true);
const mapLoaded = ref(false);
const isOwner = ref(false);
let jobUpdateInterval;

const initializeData = async () => {
  const [alerts, currentJob, stats, profile] = await Promise.all([
    fetchNui("getAlertData"),
    fetchNui("getCurrentCall"),
    fetchNui("getGroupStats")
  ]);

  globalState.alertData.value = alerts;
  groupStats.value = stats;
  
  if (currentJob) {
    jobData.value = currentJob;
    
    if (globalState.alertData.value?.locations && currentJob.id) {
      const completeJobData = globalState.alertData.value.locations.find(loc => loc.id === currentJob.id);
      if (completeJobData && completeJobData.poly) {
        jobData.value = {...currentJob, poly: completeJobData.poly};
      }
    }
  }

  loading.value = false;

  await nextTick();
  setupLeafletMap();

  isOwner.value = await fetchNui('getIsOwner');

  watch(() => globalState.alertData.value, (newData) => {
    if (map.value && newData?.locations) {
      if (jobData.value) {
        updateMapMarkers([jobData.value]);
      } else {
        updateMapMarkers(newData.locations);
      }
    }
  }, { deep: true });

  watch(() => jobData.value, (newJob) => {
    if (map.value) {
      if (newJob) {
        updateMapMarkers([newJob]);
      } else {
        updateMapMarkers(globalState.alertData.value?.locations || []);
      }
    }
  }, { deep: true });

  jobUpdateInterval = setInterval(async () => {
    try {
      const [currentJob, stats] = await Promise.all([
        fetchNui("getCurrentCall"),
        fetchNui("getGroupStats")
      ]);
      if (currentJob) {
        jobData.value = currentJob;
        if (globalState.alertData.value?.locations && currentJob.id) {
          const completeJobData = globalState.alertData.value.locations.find(loc => loc.id === currentJob.id);
          if (completeJobData && completeJobData.poly) {
            jobData.value = {...currentJob, poly: completeJobData.poly};
          }
        }
      } else {
        jobData.value = null;
      }
      groupStats.value = stats;
    } catch (error) {
      console.error('Failed to fetch current job or stats:', error);
    }
  }, 5000);
};

const retryInitialization = async () => {
  loading.value = true;
  await initializeData();
};

onMounted(async () => {
  await initializeData();
});

const createZonePopup = (zone, latlng) => {
  if (activePopup.value) {
    map.value.closePopup(activePopup.value);
  }
  
  selectedAlert.value = zone;
  popupPosition.value = latlng;
  
  if (!jobData.value) {
    updateMapMarkers([zone]);
  }
  
  const popupDiv = L.DomUtil.create('div', 'map-integrated-popup');
  
  const popup = L.popup({
    closeButton: false,
    className: 'map-marker-popup',
    offset: [0, -15],
    autoPan: false,
  })
  .setLatLng(latlng)
  .setContent(popupDiv)
  .openOn(map.value);
  
  activePopup.value = popup;
  
  return popup;
};

const closePopup = () => {
  if (activePopup.value) {
    map.value.closePopup(activePopup.value);
    activePopup.value = null;
    
    if (previousZoom.value !== map.value.getZoom()) {
      const currentCenter = map.value.getCenter();
      
      map.value.setView(currentCenter, previousZoom.value, {
        zoom: {
          animate: true
        }
      });
    }
    
    if (!jobData.value && globalState.alertData.value?.locations) {
      selectedAlert.value = null;
      updateMapMarkers(globalState.alertData.value.locations);
    }
  } else {
    selectedAlert.value = null;
  }
};

const copyToClipboard = (text) => {
    navigator.clipboard.writeText(text);
    toast.add({
        severity: "success",
        summary: locale("tablet", "clipboard_success"),
        detail: text,
        life: 3000,
    });
};
</script>

<template>
  <div v-if="loading" class="loading-container">
    <ProgressSpinner class="loading-spinner" />
  </div>
  <div v-else-if="!groupStats" class="error-container">
    <div class="error-message">
      <i class="pi pi-exclamation-triangle"></i>
      <h2>{{ locale('tablet', 'not_active_worker') }}</h2>
      <p>{{ locale('tablet', 'tablet_not_accessible') }}</p>
      <Button @click="retryInitialization" label="Try Again" class="p-button-primary p-button-sm" />
    </div>
  </div>
  <div v-else class="tablet-container" :class="{ 'tablet-full': globalState.isTabletMode.value }" @keydown.esc.prevent="closePopup() || fetchNui('close')">
    <ConfirmPopup />
    <div class="main-content">
      <div id="map" class="map-container">
        <div v-if="!mapLoaded" class="map-loader">
          <ProgressSpinner class="loading-spinner" />
        </div>
      </div>
      
      <teleport v-if="selectedAlert && !isMovingToZone && activePopup" to=".map-marker-popup .leaflet-popup-content">
        <div class="map-popup-content"
          :class="{
            'down': selectedAlert.down && !selectedAlert.taken,
            'taken': selectedAlert.taken,
            'up': !selectedAlert.down
          }">
          <div class="popup-header">
            <div class="status-indicator">
              <i v-if="selectedAlert.down && !selectedAlert.taken" class="pi pi-times-circle"></i>
              <i v-else-if="selectedAlert.taken" class="pi pi-exclamation-triangle"></i>
              <i v-else class="pi pi-check-circle"></i>
            </div>
            <div class="header-text">
              <h3>{{ selectedAlert.street }}</h3>
              <span class="subtitle">{{ locale('tablet', 'electrical_grid_malfunction') }}</span>
            </div>
            <Button class="close-button" 
                    icon="pi pi-times"
                    severity="danger"
                    text
                    rounded
                    @click="closePopup" />
          </div>
          
          <div class="popup-body">
            <div class="info-section">              
              <div v-if="selectedAlert.phone" class="info-row clickable" @click="copyToClipboard(selectedAlert.phone)">
                <div class="info-label">
                  <i class="pi pi-phone"></i>
                  <span>{{ locale('tablet', 'phone') }}:</span>
                </div>
                <div class="info-value">{{ selectedAlert.phone }}</div>
              </div>
              
              <div v-if="selectedAlert.problems && selectedAlert.problems.length" class="info-row">
                <div class="info-label">
                  <i class="pi pi-exclamation-triangle"></i>
                  <span>{{ locale('tablet', 'issues') }}:</span>
                </div>
                <div class="info-value issues">{{ selectedAlert.problems.length }}</div>
              </div>
              
              <div v-if="selectedAlert.pay" class="info-row">
                <div class="info-label">
                  <i class="pi pi-dollar"></i>
                  <span>{{ locale('tablet', 'payment') }}:</span>
                </div>
                <div class="info-value payment">${{ selectedAlert.pay }}</div>
              </div>
            </div>

            <div class="action-section">
              <div v-if="selectedAlert.down && !selectedAlert.taken" class="accept-button-container">
                <Button class="accept-btn" 
                        @click="acceptCall($event, selectedAlert.id)"
                        :disabled="!isOwner">
                  <i class="pi pi-check"></i>
                  <span>{{ locale('tablet', 'accept_call') }}</span>
                </Button>
              </div>
              <div v-else-if="selectedAlert.taken" class="status-message taken">
                <i class="pi pi-exclamation-triangle"></i>
                <span>{{ locale('tablet', 'zone_taken_info') || 'This zone is currently being worked on by another player.' }}</span>
              </div>
              <div v-else class="status-message up">
                <i class="pi pi-check-circle"></i>
                <span>{{ locale('tablet', 'zone_up_info') || 'This zone is up and working. No action required.' }}</span>
              </div>
            </div>
          </div>
        </div>
      </teleport>
    </div>

    <div class="stats-sidebar">
      <div class="stats-card">
        <div class="card-header">
          <i class="pi pi-briefcase"></i>
          <h2>{{ locale("tablet", "job_stats") }}</h2>
        </div>
        <div class="stats-grid">
          <div class="stat-box">
            <div class="stat-icon">
              <i class="pi pi-check-circle"></i>
            </div>
            <div class="stat-content">
              <span class="stat-value">{{ groupStats?.completed }}</span>
              <span class="stat-label">{{ locale("tablet", "completed_jobs") }}</span>
            </div>
          </div>
          <div class="stat-box">
            <div class="stat-icon">
              <i class="pi pi-dollar"></i>
            </div>
            <div class="stat-content">
              <span class="stat-value">${{ groupStats?.earnings }}</span>
              <span class="stat-label">{{ locale("tablet", "total_earnings") }}</span>
            </div>
          </div>
        </div>
      </div>

      <div v-if="!jobData" class="calls-card">
        <div class="card-header">
          <i class="pi pi-bell"></i>
          <h2>{{ locale('tablet', 'active_calls') }}</h2>
        </div>
        <div class="calls-content">
          <div v-if="!globalState.alertData.value?.locations" class="loading-container">
            <ProgressSpinner class="loading-spinner" />
          </div>
          <template v-else>
            <div v-if="globalState.alertData.value?.locations?.length === 0" class="no-calls">
              <i class="pi pi-exclamation-circle"></i>
              <span>{{ locale('tablet', 'no_active_calls') }}</span>
            </div>
            <div v-else-if="filteredCalls.length === 0" class="no-calls">
              <i class="pi pi-exclamation-circle"></i>
              <span>{{ locale('tablet', 'no_pending_calls') || 'No pending calls requiring attention' }}</span>
            </div>
            <div v-else class="calls-list">
              <div v-for="call in filteredCalls" :key="call.id" class="call-item">
                <div class="call-icon">
                  <i v-if="call.down && !call.taken" class="pi pi-times-circle" style="color:#d9534f;"></i>
                  <i v-else-if="call.taken" class="pi pi-exclamation-triangle" style="color:#ffc107;"></i>
                  <i v-else class="pi pi-check-circle" style="color:#57b657;"></i>
                </div>
                <div class="call-info" >
                  <h4>{{ call.street }}</h4>
                  <div class="call-tags" v-if="call.down && !call.taken" >
                    <div
                        class="tag problems">
                      <i class="pi pi-exclamation-triangle"></i>
                      <span>{{ call.problems.length }}</span>
                    </div>
                    <div class="tag payment" v-if="call.down && !call.taken" >
                      <i class="pi pi-dollar"></i>
                      <span>${{ call.pay }}</span>
                    </div>
                  </div>
                </div>
              <Button v-if="call.down && !call.taken"
                class="p-button-success accept-btn" 
                @click="acceptCall($event, call.id)"
                icon="pi pi-check"
                :disabled="!isOwner" />
              </div>
            </div>
          </template>
        </div>
      </div>

      <div v-if="jobData != null" class="job-card">
        <div class="card-header">
          <i class="pi pi-wrench"></i>
          <h2>{{ locale("tablet", "current_job") }}</h2>
        </div>
        <div class="job-info">
          <div class="info-grid">
            <div class="info-item">
              <i class="pi pi-map-marker"></i>
              <span>{{ jobData.street }}</span>
            </div>
            <div class="info-item">
              <i class="pi pi-exclamation-triangle"></i>
              <span>{{ jobData.problems.length }}</span>
            </div>
            <div class="info-item payment">
              <i class="pi pi-dollar"></i>
              <span>${{ jobData.pay }}</span>
            </div>
          </div>
          <div class="job-progress">
            <Button class="p-button-danger cancel-btn" 
                    @click="cancelJob($event)"
                    :label="locale('tablet', 'cancel_job')"
                    :disabled="!isOwner" />
          </div>
        </div>
      </div>
    </div>

    <Toast />
  </div>
</template>

<style scoped lang="scss">
.tablet-container {
    position: relative;
    padding: 0.5vh 0.5vh 0.5vh 0.5vh;
    height: 100%;
    width: 70%;
    color: white;
    min-height: 71vh;
    max-height: 71vh;
    background-color: black;
    border-radius: 1vh;

    &.tablet-full {
      width: 100%;
      min-height: unset;
      max-height: unset;
    }

    .main-content {
      width: 100%;
      height: 100%;
      border-radius: 0.6vh;
      overflow: hidden;

      #map {
        width: 100%;
        height: 100%;
        border-radius: 0.6vh;
      }
    }
  }

  .stats-sidebar {
    position: absolute;
    top: 0.5vh;
    right: 0.5vh;
    bottom: 0.5vh;
    width: 40vh;
    display: flex;
    flex-direction: column;
    gap: 2vh;
    z-index: 1000;
    background: rgba(0, 0, 0, 0.85);
    backdrop-filter: blur(10px);
    padding: 1vh;
    border: 1px solid rgba(255, 255, 255, 0.1);

    .stats-card, .job-card {
      background-color: rgb(32, 32, 32);
      border-radius: 0.8vh;
      padding: 2vh;

      .card-header {
        display: flex;
        align-items: center;
        gap: 1vh;
        padding-bottom: 1.5vh;
        margin-bottom: 1.5vh;
        border-bottom: 1px solid rgba(255, 255, 255, 0.1);

        i {
          font-size: 2vh;
          color: rgb(87, 182, 87);
        }

        h2 {
          margin: 0;
          font-size: 1.8vh;
          font-weight: 600;
        }
      }
    }

    .stats-card {
      .level-info {
        margin-bottom: 2vh;

        .level-header {
          display: flex;
          justify-content: space-between;
          align-items: center;
          margin-bottom: 1vh;

          .level-tag {
            font-size: 1.4vh;
            font-weight: 600;
            color: rgb(255, 196, 0);
          }

          .xp-counter {
            font-size: 1.2vh;
            color: rgba(255, 255, 255, 0.7);
          }
        }

        .xp-bar {
          height: 1vh;
          border-radius: 0.5vh;

          :deep(.p-progressbar-value) {
            background: linear-gradient(90deg, rgb(255, 196, 0) 0%, rgb(255, 215, 85) 100%);
          }
        }
      }

      h3 {
        font-size: 1.6vh;
        font-weight: 600;
        margin-bottom: 1vh;
        color: white;
      }

      .stats-grid {
        display: grid;
        gap: 1.5vh;
        
        .stat-box {
          display: flex;
          align-items: center;
          gap: 1.5vh;
          padding: 1.5vh;
          background: rgba(255, 255, 255, 0.05);
          border-radius: 0.8vh;

          .stat-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 4.5vh;
            height: 4.5vh;
            background: rgba(87, 182, 87, 0.1);
            border-radius: 0.6vh;

            i {
              font-size: 2vh;
              color: rgb(87, 182, 87);
            }
          }

          .stat-content {
            display: flex;
            flex-direction: column;
            gap: 0.4vh;

            .stat-value {
              font-size: 1.5vh;
              font-weight: 600;
            }

            .stat-label {
              font-size: 1.2vh;
              color: rgb(200, 200, 200);
            }
          }
        }
      }
    }

    .job-card {
      .job-info {
        .info-grid {
          display: grid;
          align-items: center;
          gap: 1vh;

          .info-item {
            display: flex;
            align-items: center;
            gap: 1vh;
            padding: 1.2vh;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 0.6vh;
            font-size: 1.3vh;
            
            &.clickable {
              cursor: pointer;
              &:hover {
                background: rgba(255, 255, 255, 0.08);
                color: rgb(87, 182, 87);
              }
            }

            &.payment {
              color: rgb(87, 182, 87);
            }

            i {
              font-size: 1.4vh;
              color: rgb(87, 182, 87);
            }
          }
        }

        .job-type {
          display: flex;
          align-items: center;
          gap: 1vh;
          padding: 1vh 1.5vh;
          background: rgba(87, 182, 87, 0.1);
          border-radius: 0.6vh;
          margin-bottom: 1.5vh;

          i {
            font-size: 1.4vh;
            color: rgb(87, 182, 87);
          }

          span {
            font-size: 1.3vh;
            font-weight: 600;
            color: rgb(87, 182, 87);
          }
        }

        .job-progress {
          .cancel-btn {
            width: 100%;
            margin-top: 2vh;
            background: transparent;
            border: 1px solid rgb(220, 53, 69);
            color: rgb(220, 53, 69);

            &:hover {
              background: rgba(220, 53, 69, 0.1);
            }
          }
        }
      }
    }

    .calls-card {
      background-color: rgb(32, 32, 32);
      border-radius: 0.8vh;
      padding: 2vh;
      flex: 1;
      display: flex;
      flex-direction: column;
      overflow: hidden;

      .card-header {
        display: flex;
        align-items: center;
        gap: 1vh;
        padding-bottom: 1.5vh;
        margin-bottom: 1.5vh;
        border-bottom: 1px solid rgba(255, 255, 255, 0.1);

        i {
          font-size: 2vh;
          color: rgb(87, 182, 87);
        }

        h2 {
          margin: 0;
          font-size: 1.8vh;
          font-weight: 600;
        }
      }

      .calls-content {
        flex: 1;
        overflow-y: auto;
        padding-right: 0.5vh;

        &::-webkit-scrollbar {
          width: 0.4vh;
        }

        &::-webkit-scrollbar-track {
          background: rgba(255, 255, 255, 0.05);
          border-radius: 1vh;
          margin: 0.5vh;
        }

        &::-webkit-scrollbar-thumb {
          background: rgba(87, 182, 87, 0.3);
          border-radius: 1vh;

          &:hover {
            background: rgba(87, 182, 87, 0.5);
          }
        }
      }

      .calls-list {
        display: flex;
        flex-direction: column;
        gap: 1vh;
        padding: 0.5vh;

        .call-item {
          display: flex;
          gap: 1.5vh;
          background: rgba(255, 255, 255, 0.05);
          border-radius: 0.8vh;
          padding: 1.5vh;
          transition: all 0.2s ease;
          align-items: center;

          &:hover {
            background: rgba(255, 255, 255, 0.08);
            transform: translateY(-0.2vh);
          }

          &.locked {
            opacity: 0.7;

            .call-icon {
              position: relative;
              
              .title-icon {
                display: flex;
                align-items: center;
                justify-content: center;
                width: 3.2vh;
                height: 3.2vh;
                background: rgba(0,0,0,0.7);
                border-radius: 50%;
                box-shadow: 0 0.2vh 0.4vh rgba(0,0,0,0.18);
                border: 2px solid var(--popup-zone-color, #57b657);

                i {
                  font-size: 1.7vh;
                  color: var(--popup-zone-color, #57b657);
                }
              }
            }

            &:hover {
              transform: none;
            }
          }

          .call-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 5vh;
            height: 5vh;
            border-radius: 0.6vh;

            &:has(i.pi-times-circle) {
              background: #00000081;
            }
            
            &:has(i.pi-exclamation-triangle) {
              background: #ffc107;
              border-color: #ffc107;
            }
            
            &:has(i.pi-check-circle) {
              background: #57b657;
              border-color: #57b657;
            }

            i {
              font-size: 2.5vh;
              color: white;
            }
          }

          .call-info {
            flex: 1;
            margin-right: 1vh;

            h4 {
              margin: 0 0 1.2vh 0;
              font-size: 1.6vh;
              font-weight: 600;
              color: white;
            }

            .call-tags {
              display: flex;
              flex-wrap: nowrap;
              gap: 0.8vh;
              overflow-x: hidden;
              width: 100%;

              .tag {
                display: flex;
                align-items: center;
                gap: 0.5vh;
                padding: 0.6vh 1vh;
                background: rgba(255, 255, 255, 0.05);
                border-radius: 0.4vh;
                font-size: 1.2vh;
                color: rgb(200, 200, 200);
                white-space: nowrap;
                flex-shrink: 0;

                span {
                  max-width: 10vh;
                  overflow: hidden;
                  text-overflow: ellipsis;
                  white-space: nowrap;
                }

                &.clickable {
                  cursor: pointer;
                  transition: all 0.2s ease;

                  &:hover {
                    background: rgba(87, 182, 87, 0.1);
                    color: rgb(87, 182, 87);
                  }
                }

                &.payment {
                  background: rgba(87, 182, 87, 0.1);
                  color: rgb(87, 182, 87);
                }

                &.problems {
                  background: #ffc1072f;
                  color: #ffc107;
                }

                i {
                  font-size: 1.2vh;
                }
              }
            }
          }

          .accept-btn {
            width: 4vh;
            height: 4vh;
            min-width: 4vh;
            padding: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            background: rgb(87, 182, 87);
            border: none;
            border-radius: 0.4vh;
            transition: all 0.2s ease;

            i {
              font-size: 1.6vh;
            }

            &:hover {
              background: darken(rgb(87, 182, 87), 10%);
              transform: translateY(-0.2vh);
            }

            &:active {
              transform: translateY(0);
            }
          }
        }
      }

      .no-calls {
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        height: 100%;
        gap: 1vh;
        color: rgb(200, 200, 200);

        i {
          font-size: 3vh;
          opacity: 0.5;
        }

        span {
          font-size: 1.4vh;
          text-align: center;
        }
      }
    }
  }

:global(.custom-marker-container) {
  background: transparent;
  border: none;
}

:global(.custom-marker) {
  display: flex;
  flex-direction: column;
  align-items: center;
}

:global(.marker-icon) {
  width: 32px;
  height: 32px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(0, 0, 0, 0.75);
  border-radius: 50%;
  border: 2px solid #d9534f;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.3);
}

:global(.marker-icon i) {
  font-size: 18px;
  color: #d9534f;
}

:global(.marker-point) {
  width: 0;
  height: 0;
  border-left: 8px solid transparent;
  border-right: 8px solid transparent;
  border-top: 12px solid rgba(0, 0, 0, 0.75);
  margin-top: -2px;
}

.loading-container {
  display: flex;
  align-items: center;
  justify-content: center;
  height: 100vh;
  width: 100vw;
  background-color: black;
  position: fixed;
  top: 0;
  left: 0;
  z-index: 9999;

  .loading-spinner {
    width: 5vh;
    height: 5vh;
  }
}

.map-container {
  position: relative;
  width: 100%;
  height: 100%;
  border-radius: 0.6vh;

  .map-loader {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    display: flex;
    align-items: center;
    justify-content: center;
    background-color: rgba(0, 0, 0, 0.8);
    z-index: 1000;
    border-radius: 0.6vh;

    .loading-spinner {
      width: 4vh;
      height: 4vh;
    }
  }
}

.error-container {
  display: flex;
  align-items: center;
  justify-content: center;
  height: 100vh;
  width: 100vw;
  background-color: black;
  position: fixed;
  top: 0;
  left: 0;
  z-index: 9999;
  color: white;

  .error-message {
    text-align: center;
    padding: 2vh;

    i {
      font-size: 5vh;
      color: #d9534f;
      margin-bottom: 2vh;
    }

    h2 {
      font-size: 2.5vh;
      margin-bottom: 1vh;
    }

    p {
      font-size: 1.8vh;
      color: rgba(255, 255, 255, 0.7);
      margin-bottom: 2vh;
    }

    .p-button {
      margin-top: 1vh;
    }
  }
}
</style>
