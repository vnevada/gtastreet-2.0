let addictionData = {};
let configData = {};
let isUIVisible = false;

const addictionUI = document.getElementById("addictionUI");
const addictionsGrid = document.getElementById("addictionsGrid");
const closeBtn = document.getElementById("closeBtn");
const detailModal = document.getElementById("detailModal");
const modalClose = document.getElementById("modalClose");
const modalTitle = document.getElementById("modalTitle");
const modalBody = document.getElementById("modalBody");
const notificationsContainer = document.getElementById("notifications");

const confirmationModal = document.getElementById("confirmationModal");
const confirmationClose = document.getElementById("confirmationClose");
const confirmationTitle = document.getElementById("confirmationTitle");
const confirmationCost = document.getElementById("confirmationCost");
const confirmationDuration = document.getElementById("confirmationDuration");
const confirmationCancel = document.getElementById("confirmationCancel");
const confirmationConfirm = document.getElementById("confirmationConfirm");

let pendingAction = null;
let pendingData = null;

let jobUIVisible = false;
let currentPlayers = [];
let currentSubject = null;
let selectedPlayerId = null;
let analysisInProgress = false;

const jobUI = document.getElementById("jobUI");
const jobCloseBtn = document.getElementById("jobCloseBtn");
const subjectSelectionPanel = document.getElementById("subjectSelectionPanel");
const bloodTestingPanel = document.getElementById("bloodTestingPanel");
const bloodResultsPanel = document.getElementById("bloodResultsPanel");
const subjectsGrid = document.getElementById("subjectsGrid");
const subjectCountElement = document.getElementById("subjectCount");
const severeCountElement = document.getElementById("severeCount");
const backToSelectionBtn = document.getElementById("backToSelection");
const backToSelectionFromResultsBtn = document.getElementById(
  "backToSelectionFromResults"
);
const backToSelectionFromHistoryBtn = document.getElementById(
  "backToSelectionFromHistory"
);
const currentSubjectNameElement = document.getElementById("currentSubjectName");
const currentSubjectDetailsElement = document.getElementById(
  "currentSubjectDetails"
);
const resultsGrid = document.getElementById("resultsGrid");
const jobDetailModal = document.getElementById("jobDetailModal");
const jobModalClose = document.getElementById("jobModalClose");
const treatmentModal = document.getElementById("treatmentModal");
const treatmentModalClose = document.getElementById("treatmentModalClose");
const commitmentModal = document.getElementById("commitmentModal");
const commitmentClose = document.getElementById("commitmentClose");

const testingStatus = document.getElementById("testingStatus");
const statusIcon = document.getElementById("statusIcon");
const statusTitle = document.getElementById("statusTitle");
const statusDescription = document.getElementById("statusDescription");

const bloodHistoryPanel = document.getElementById("bloodHistoryPanel");
const historyGrid = document.getElementById("historyGrid");
const totalTestsElement = document.getElementById("totalTests");
const highRiskCasesElement = document.getElementById("highRiskCases");
let currentState = "selection";
let currentConfig = null;
let currentTestingStep = 0;
let testingTimer = null;
let lastAnalysisWarningTime = 0;
let isCompactMode = false;
let stomachPumpVisible = false;
let currentOverdosedPatients = [];
let currentPumpPatient = null;
let pumpAnalysisInProgress = false;

function initializeViewMode() {
  const savedMode = localStorage.getItem("envi-addictions-view-mode");
  isCompactMode = savedMode !== "fullscreen";
  updateViewMode();
}

function toggleViewMode() {
  isCompactMode = !isCompactMode;
  localStorage.setItem(
    "envi-addictions-view-mode",
    isCompactMode ? "compact" : "fullscreen"
  );
  updateViewMode();
}

function updateViewMode() {
  const addictionContainer = document.getElementById("addictionUI");
  const jobContainer = document.getElementById("jobUI");
  const stomachPumpContainer = document.getElementById("stomachPumpUI");
  const paintingContainer = document.getElementById("paintingUI");
  const viewToggleBtn = document.getElementById("viewToggleBtn");
  const jobViewToggleBtn = document.getElementById("jobViewToggleBtn");
  const stomachPumpViewToggleBtn = document.getElementById(
    "stomachPumpViewToggleBtn"
  );

  if (addictionContainer) {
    addictionContainer.classList.add("transitioning");
  }
  if (jobContainer) {
    jobContainer.classList.add("transitioning");
  }
  if (stomachPumpContainer) {
    stomachPumpContainer.classList.add("transitioning");
  }
  if (paintingContainer) {
    paintingContainer.classList.add("transitioning");
  }

  if (addictionContainer) {
    if (isCompactMode) {
      addictionContainer.classList.add("compact-mode");
    } else {
      addictionContainer.classList.remove("compact-mode");
    }
  }

  if (jobContainer) {
    if (isCompactMode) {
      jobContainer.classList.add("compact-mode");
    } else {
      jobContainer.classList.remove("compact-mode");
    }
  }

  if (stomachPumpContainer) {
    if (isCompactMode) {
      stomachPumpContainer.classList.add("compact-mode");
    } else {
      stomachPumpContainer.classList.remove("compact-mode");
    }
  }

  const newIcon = isCompactMode ? "fas fa-expand-alt" : "fas fa-compress-alt";
  if (viewToggleBtn) {
    const icon = viewToggleBtn.querySelector("i");
    if (icon) {
      icon.className = newIcon;
    }
  }
  if (jobViewToggleBtn) {
    const icon = jobViewToggleBtn.querySelector("i");
    if (icon) {
      icon.className = newIcon;
    }
  }
  if (stomachPumpViewToggleBtn) {
    const icon = stomachPumpViewToggleBtn.querySelector("i");
    if (icon) {
      icon.className = newIcon;
    }
  }

  setTimeout(() => {
    if (addictionContainer) {
      addictionContainer.classList.remove("transitioning");
    }
    if (jobContainer) {
      jobContainer.classList.remove("transitioning");
    }
    if (stomachPumpContainer) {
      stomachPumpContainer.classList.remove("transitioning");
    }
  }, 300);

  updateExistingElementsForViewMode();
}

function updateExistingElementsForViewMode() {
  updateModalViewMode();

  updateEmptyStatesViewMode();
}

function updateModalViewMode() {
  const modals = [
    document.getElementById("detailModal"),
    document.getElementById("jobDetailModal"),
    document.getElementById("treatmentModal"),
    document.getElementById("commitmentModal"),
    document.getElementById("confirmationModal"),
    document.getElementById("finalCommitModal"),
  ];

  modals.forEach((modal) => {
    if (modal && modal.style.display === "block") {
      if (isCompactMode) {
        modal.classList.add("compact-modal");
      } else {
        modal.classList.remove("compact-modal");
      }
    }
  });
}

function updateEmptyStatesViewMode() {
  const emptyStates = document.querySelectorAll(".empty-state");

  emptyStates.forEach((emptyState) => {
    const emptyIcon = emptyState.querySelector(".empty-icon");
    const emptyTitle = emptyState.querySelector("h3");
    const emptyText = emptyState.querySelector("p");

    if (isCompactMode) {
      emptyState.style.cssText = `
                padding: 1.5vw 1.2vw !important;
                border-radius: 1vw !important;
            `;

      if (emptyIcon) {
        emptyIcon.style.cssText = `
                    width: 3vw !important;
                    height: 3vw !important;
                    font-size: 1.4vw !important;
                    margin-bottom: 0.6vw !important;
                    box-shadow: 0 0.4vw 1vw rgba(100, 200, 255, 0.4) !important;
                `;
      }

      if (emptyTitle) {
        emptyTitle.style.cssText = `
                    font-size: 1vw !important;
                    margin-bottom: 0.3vw !important;
                `;
      }

      if (emptyText) {
        emptyText.style.cssText = `
                    font-size: 0.7vw !important;
                `;
      }
    } else {
      emptyState.style.cssText = "";

      if (emptyIcon) {
        emptyIcon.style.cssText = "";
      }

      if (emptyTitle) {
        emptyTitle.style.cssText = "";
      }

      if (emptyText) {
        emptyText.style.cssText = "";
      }
    }
  });
}

function showJobUI(bloodVials, testMode = false) {
  jobUIVisible = true;

  initializeViewMode();

  currentPlayers = bloodVials || [];
  const jobContainer = document.getElementById("jobUI");
  const subjectSelectionPanel = document.getElementById(
    "subjectSelectionPanel"
  );
  const bloodTestingPanel = document.getElementById("bloodTestingPanel");
  const bloodResultsPanel = document.getElementById("bloodResultsPanel");
  const bloodHistoryPanel = document.getElementById("bloodHistoryPanel");

  jobContainer.style.display = "block";
  subjectSelectionPanel.style.display = "flex";
  bloodTestingPanel.style.display = "none";
  bloodResultsPanel.style.display = "none";
  bloodHistoryPanel.style.display = "none";

  updateViewMode();

  updateBloodVialsGrid(currentPlayers);

  setupEventListeners();
}

function closeJobUI() {
  if (!jobUIVisible) return;

  if (analysisInProgress) {
    showNotification(
      "Analysis in Progress",
      "Please wait for the blood analysis to complete before closing",
      "warning",
      3000
    );
    return;
  }

  jobUIVisible = false;
  currentPlayers = [];
  currentSubject = null;
  selectedPlayerId = null;

  jobDetailModal.style.display = "none";
  treatmentModal.style.display = "none";
  commitmentModal.style.display = "none";

  jobUI.style.display = "none";

  fetch(`https://${"envi-addictions"}/closeJobUI`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({}),
  });
}

function updateBloodVialsGrid(bloodVials) {
  if (!subjectsGrid) return;

  const priorityCount = bloodVials.filter((v) => v.hasSevereAddiction).length;
  subjectCountElement.textContent = bloodVials.length;
  severeCountElement.textContent = priorityCount;

  subjectsGrid.innerHTML = "";

  if (bloodVials.length === 0) {
    subjectsGrid.innerHTML = `
            <div class="no-subjects">
                <i class="fas fa-vial"></i>
                <h3>No Blood Vials Available</h3>
                <p>Use a syringe kit to collect blood samples for testing</p>
            </div>
        `;
    return;
  }

  bloodVials.forEach((vial) => {
    const vialCard = createBloodVialCard(vial);
    subjectsGrid.appendChild(vialCard);
  });
}

function createBloodVialCard(vial) {
  const card = document.createElement("div");
  card.className = `subject-card ${
    vial.hasSevereAddiction ? "severe-risk" : ""
  }`;
  card.onclick = () => processBloodVial(vial.id);

  const statusIcon = vial.hasSevereAddiction
    ? "fa-exclamation-triangle"
    : "fa-check-circle";
  const statusClass = vial.hasSevereAddiction ? "severe" : "normal";
  const statusText = vial.hasSevereAddiction
    ? "Priority Analysis Required"
    : "Standard Blood Sample";

  const collectionDate = new Date(vial.collectionTime);
  const timeString = collectionDate.toLocaleString();

  card.innerHTML = `
        <div class="subject-header">
            <div class="subject-name">${vial.name}</div>
            <div class="subject-distance">Vial #${vial.id}</div>
        </div>
        <div class="subject-status">
            <div class="status-indicator ${statusClass}">
                <i class="fas ${statusIcon}"></i>
                <span>${statusText}</span>
            </div>
            <div class="addiction-count">
                Collected: ${timeString} by ${vial.collectedBy}
            </div>
        </div>
    `;

  return card;
}

function processBloodVial(vialIndex) {
  const vial = currentPlayers.find((v) => v.id === vialIndex);
  if (!vial) return;

  currentSubject = vial;
  selectedPlayerId = vial.id;

  startBloodVialAnalysis(vial);
}

function startBloodVialAnalysis(vial) {
  analysisInProgress = true;

  if (backToSelectionBtn) {
    backToSelectionBtn.style.display = "none";
  }

  subjectSelectionPanel.style.display = "none";
  bloodTestingPanel.style.display = "block";
  bloodResultsPanel.style.display = "none";

  currentSubjectNameElement.textContent = vial.name;
  currentSubjectDetailsElement.textContent = `Vial #${vial.id} | Blood Sample Analysis in Progress`;

  fetch(`https://envi-addictions/consumeBloodVial`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      vialIndex: vial.id,
    }),
  }).catch((error) => {
    console.error("Failed to consume blood vial:", error);
  });

  resetTestingSteps();

  statusIcon.className = "fas fa-vial";
  statusIcon.classList.add("testing");
  statusTitle.textContent = "Initializing Analysis";
  statusDescription.textContent =
    "Loading blood sample into analytical instruments...";

  setTimeout(() => {
    simulateBloodTesting();
  }, 1000);
}

function resetTestingSteps() {
  for (let i = 1; i <= 4; i++) {
    const step = document.getElementById(`step${i}`);
    const fill = document.getElementById(`step${i}Fill`);
    if (step && fill) {
      step.className = "progress-step";
      fill.style.width = "0%";
    }
  }
}

function simulateBloodTesting() {
  const steps = [
    {
      id: 1,
      duration: 4000,
      icon: "fas fa-flask",
      title: "Sample Preparation",
      description:
        "Preparing blood sample for analysis - centrifuging and separating plasma...",
    },
    {
      id: 2,
      duration: 8000,
      icon: "fas fa-microscope",
      title: "Toxicology Screening",
      description: "Running comprehensive substance detection protocols...",
    },
    {
      id: 3,
      duration: 10000,
      icon: "fas fa-atom",
      title: "Chemical Analysis",
      description: "Analyzing molecular composition and metabolite levels...",
    },
    {
      id: 4,
      duration: 6000,
      icon: "fas fa-chart-line",
      title: "Data Processing",
      description:
        "Calculating concentrations and generating diagnostic report...",
    },
  ];

  let currentStepIndex = 0;

  function runStep(stepIndex) {
    if (stepIndex >= steps.length) {
      completeBloodTest();
      return;
    }

    const step = steps[stepIndex];
    const stepElement = document.getElementById(`step${step.id}`);
    const fillElement = document.getElementById(`step${step.id}Fill`);

    const progressContainer = document.getElementById("testingProgress");
    if (progressContainer) {
      if (step.id === 1) {
        progressContainer.scrollTop = 0;
      } else if (step.id === 3) {
        progressContainer.scrollTop = progressContainer.scrollHeight;
      }
    }

    statusIcon.className = step.icon;
    statusIcon.classList.add("testing");
    statusTitle.textContent = step.title;
    statusDescription.textContent = step.description;

    stepElement.className = "progress-step active";

    let progress = 0;
    const interval = setInterval(() => {
      progress += 2;
      fillElement.style.width = `${progress}%`;

      if (progress >= 100) {
        clearInterval(interval);
        stepElement.className = "progress-step completed";

        setTimeout(() => {
          runStep(stepIndex + 1);
        }, 500);
      }
    }, step.duration / 50);
  }

  runStep(0);
}

function completeBloodTest() {
  statusIcon.className = "fas fa-check-circle";
  statusIcon.classList.remove("testing");
  statusIcon.classList.add("completed");
  statusTitle.textContent = "Analysis Complete";
  statusDescription.textContent =
    "Blood analysis complete. Toxicology report generated successfully.";

  setTimeout(() => {
    showBloodTestResults();
  }, 2000);
}

function showBloodTestResults() {
  if (!currentSubject) return;

  analysisInProgress = false;

  bloodTestingPanel.style.display = "none";
  bloodResultsPanel.style.display = "block";

  document.getElementById("resultsSubjectName").textContent =
    currentSubject.name;
  document.getElementById(
    "resultsSubjectDetails"
  ).textContent = `Blood Analysis Results - Vial #${selectedPlayerId}`;

  updateBloodTestSummary(currentSubject);

  updateBloodTestResults(currentSubject.allAddictions);

  addCommitmentButtonIfNeeded(currentSubject);
}

function addCommitmentButtonIfNeeded(patient) {
  const hasSevereAddictions =
    patient.hasSevereAddiction || patient.severeAddictions?.length > 0;

  if (!hasSevereAddictions) return;

  const resultsSubjectName = document.getElementById("resultsSubjectName");
  if (!resultsSubjectName) return;

  if (resultsSubjectName.querySelector(".inline-commit-btn")) return;

  const headerRow = document.createElement("div");
  headerRow.className = "results-header-row";
  headerRow.style.cssText = `
        display: flex;
        justify-content: space-between;
        align-items: center;
        width: 100%;
        margin-bottom: 0.5rem;
    `;

  const nameSection = document.createElement("div");
  nameSection.className = "patient-name-section";
  nameSection.innerHTML = `
        <h2 style="margin: 0; color: #ffffff; font-size: 1.8rem;">${patient.name}</h2>
        <div style="color: #888; font-size: 0.9rem; margin-top: 0.2rem;">
            <i class="fas fa-exclamation-triangle" style="color: #ff6464; margin-right: 0.5rem;"></i>
            Severe Addiction Detected
        </div>
    `;

  const buttonSection = document.createElement("div");
  buttonSection.className = "commit-button-section";
  buttonSection.innerHTML = `
        <button class="inline-commit-btn" onclick="showCommitmentConfirmation()" style="
            background: linear-gradient(135deg, #ff4757, #ff3742);
            color: white;
            border: none;
            padding: 0.8rem 1.5rem;
            border-radius: 0.6rem;
            font-weight: 600;
            font-size: 0.9rem;
            cursor: pointer;
            transition: all 0.3s ease;
            white-space: nowrap;
            box-shadow: 0 4px 15px rgba(255, 71, 87, 0.3);
        " onmouseover="this.style.background='linear-gradient(135deg, #ff3742, #ff2733)'; this.style.transform='translateY(-2px)'; this.style.boxShadow='0 6px 20px rgba(255, 71, 87, 0.4)'" onmouseout="this.style.background='linear-gradient(135deg, #ff4757, #ff3742)'; this.style.transform='translateY(0)'; this.style.boxShadow='0 4px 15px rgba(255, 71, 87, 0.3)'">
            <i class="fas fa-gavel" style="margin-right: 0.5rem;"></i>
            Commit To Involuntary Rehab
        </button>
    `;

  const originalText = resultsSubjectName.textContent;
  resultsSubjectName.textContent = "";

  headerRow.appendChild(nameSection);
  headerRow.appendChild(buttonSection);

  resultsSubjectName.appendChild(headerRow);
}

function updateBloodTestSummary(player) {
  const addictions = player.allAddictions;
  let totalRisk = 0;
  let severeCount = 0;
  let totalAddictions = 0;

  for (const [type, data] of Object.entries(addictions)) {
    const level = data.currentLevel || "None";
    const points = data.points || 0;

    if (level !== "None" && points > 0) {
      totalAddictions++;
      const riskLevel = getLevelRisk(data.currentLevel, type);
      if (riskLevel === "critical" || riskLevel === "high") {
        severeCount++;
        totalRisk += riskLevel === "critical" ? 100 : 75;
      } else if (riskLevel === "medium") {
        totalRisk += 50;
      } else {
        totalRisk += 25;
      }
    }
  }

  const avgRisk = totalAddictions > 0 ? totalRisk / totalAddictions : 0;

  const mentalStateElement = document.getElementById("resultsMentalState");
  let mentalState, mentalStateColor;

  if (avgRisk >= 75) {
    mentalState = "CRITICAL";
    mentalStateColor = "#ff6464";
  } else if (avgRisk >= 50) {
    mentalState = "UNSTABLE";
    mentalStateColor = "#ff9664";
  } else if (avgRisk >= 25) {
    mentalState = "STRESSED";
    mentalStateColor = "#ffff64";
  } else {
    mentalState = "STABLE";
    mentalStateColor = "#64ff64";
  }

  mentalStateElement.textContent = mentalState;
  mentalStateElement.style.color = mentalStateColor;

  const riskLevelElement = document.getElementById("resultsRiskLevel");
  let riskLevel, riskColor;

  if (severeCount > 0) {
    riskLevel = "HIGH";
    riskColor = "#ff6464";
  } else if (avgRisk >= 50) {
    riskLevel = "MEDIUM";
    riskColor = "#ff9664";
  } else {
    riskLevel = "LOW";
    riskColor = "#64ff64";
  }

  riskLevelElement.textContent = riskLevel;
  riskLevelElement.style.color = riskColor;
}

function updateBloodTestResults(addictions) {
  resultsGrid.innerHTML = "";

  let hasActiveAddictions = false;

  for (const [substanceType, data] of Object.entries(addictions)) {
    if (configData.Addictions && configData.Addictions[substanceType]) {
      const level = data.currentLevel || "None";
      const points = data.points || 0;

      if (level !== "None" && points > 0) {
        hasActiveAddictions = true;
        const card = createJobAddictionCard(substanceType, data);
        resultsGrid.appendChild(card);
      }
    }
  }

  if (!hasActiveAddictions) {
    const emptyStateDiv = document.createElement("div");
    emptyStateDiv.className = "empty-state";

    if (isCompactMode) {
      emptyStateDiv.style.cssText = `
                padding: 1.5vw 1.2vw !important;
                border-radius: 1vw !important;
            `;
    }

    emptyStateDiv.innerHTML = `
            <div class="empty-icon" ${
              isCompactMode
                ? 'style="width: 3vw !important; height: 3vw !important; font-size: 1.4vw !important; margin-bottom: 0.6vw !important; box-shadow: 0 0.4vw 1vw rgba(100, 200, 255, 0.4) !important;"'
                : ""
            }>
                <i class="fas fa-shield-alt"></i>
            </div>
            <h3 ${
              isCompactMode
                ? 'style="font-size: 1vw !important; margin-bottom: 0.3vw !important;"'
                : ""
            }>No Active Addictions</h3>
            <p ${
              isCompactMode ? 'style="font-size: 0.7vw !important;"' : ""
            }>Your neural pathways are currently stable</p>
        `;
    resultsGrid.appendChild(emptyStateDiv);
  }
}

function createJobAddictionCard(substanceType, data) {
  const config = configData.Addictions[substanceType];
  if (!config) return null;

  const card = document.createElement("div");
  card.className = `addiction-card ${substanceType}`;

  if (data.currentLevel) {
    const riskLevel = getLevelRisk(data.currentLevel, substanceType);
    if (riskLevel === "critical" || riskLevel === "high") {
      card.classList.add("severe");
    } else if (riskLevel === "medium") {
      card.classList.add("high-risk");
    }
  }

  const level = data.currentLevel || "None";
  const levelClass = `level-${getLevelRisk(level, substanceType)}`;
  const points = data.points || 0;

  const maxPossiblePoints = getMaxPossiblePoints(substanceType);
  const progressPercentage =
    maxPossiblePoints > 0
      ? Math.min((points / maxPossiblePoints) * 100, 100)
      : 0;

  const canTreat =
    data.currentLevel && data.currentLevel !== "None" && points > 0;
  const isSevere =
    getLevelRisk(level, substanceType) === "critical" ||
    getLevelRisk(level, substanceType) === "high";

  card.innerHTML = `
        <div class="addiction-header">
            <div class="addiction-name">
                <div class="addiction-icon ${substanceType}">
                    <i class="${getSubstanceIcon(substanceType)}"></i>
                </div>
                ${getSubstanceName(substanceType)}
            </div>
            <div class="addiction-level ${levelClass}">${level}</div>
        </div>
        
        <div class="progress-section">
            <div class="progress-label">
                <span class="progress-text">Addiction Progress</span>
                <span class="progress-percentage">${Math.round(
                  progressPercentage
                )}%</span>
            </div>
            <div class="progress-bar ${
              progressPercentage > 0 ? "has-progress" : ""
            }">
                <div class="progress-fill ${substanceType}" style="width: ${progressPercentage}%"></div>
            </div>
        </div>
        
        <div class="addiction-stats">
            <div class="stat-item">
                <div class="stat-item-label">Units Consumed</div>
                <div class="stat-item-value">${points}</div>
            </div>
            <div class="stat-item">
                <div class="stat-item-label">Risk Level</div>
                <div class="stat-item-value">${getLevelRisk(
                  level,
                  substanceType
                ).toUpperCase()}</div>
            </div>
        </div>
        
        ${
          canTreat
            ? `
            <div class="addiction-actions">
                <button class="addiction-action-btn details-btn" data-substance="${substanceType}">
                    <i class="fas fa-info-circle"></i>
                    <span>Details</span>
                </button>
                ${
                  isSevere
                    ? `
                    <button class="addiction-action-btn treat-btn" data-substance="${substanceType}">
                        <i class="fas fa-syringe"></i>
                        <span>Authorize Treatment</span>
                    </button>
                `
                    : ""
                }
            </div>
        `
            : ""
        }
    `;

  card.addEventListener("click", (e) => {
    if (!e.target.closest(".addiction-actions")) {
      showJobAddictionDetails(substanceType, data);
    }
  });

  const detailsBtn = card.querySelector(".details-btn");
  if (detailsBtn) {
    detailsBtn.addEventListener("click", (e) => {
      e.stopPropagation();
      showJobAddictionDetails(substanceType, data);
    });
  }

  const treatBtn = card.querySelector(".treat-btn");
  if (treatBtn) {
    treatBtn.addEventListener("click", (e) => {
      e.stopPropagation();
      showJobTreatmentConfirmation(substanceType);
    });
  }

  applySubstanceColors(card, substanceType);

  return card;
}

function showJobAddictionDetails(substanceType, data) {
  const displayName = getSubstanceName(substanceType);
  const level = data.currentLevel || "None";
  const points = data.points || 0;

  const jobModalTitle = document.getElementById("jobModalTitle");
  const jobModalBody = document.getElementById("jobModalBody");

  if (!jobModalTitle || !jobModalBody) {
    console.error("Job modal elements not found");
    return;
  }

  jobModalTitle.textContent = `${displayName} - Medical Assessment`;

  jobModalBody.innerHTML = `
        <div class="detail-section">
            <h3><i class="fas fa-chart-line"></i> Current Status</h3>
            <div class="detail-stats">
                <div class="detail-stat">
                    <span class="detail-label">Addiction Level:</span>
                    <span class="detail-value">${level}</span>
                </div>
                <div class="detail-stat">
                    <span class="detail-label">Addiction Points:</span>
                    <span class="detail-value">${points}</span>
                </div>
                <div class="detail-stat">
                    <span class="detail-label">Risk Assessment:</span>
                    <span class="detail-value">${getLevelRisk(
                      level,
                      substanceType
                    ).toUpperCase()}</span>
                </div>
            </div>
        </div>
        
        <div class="detail-section">
            <h3><i class="fas fa-exclamation-triangle"></i> Risk Assessment</h3>
            <div class="risk-assessment">
                <div class="risk-item">
                    <span class="risk-label">Overall Risk:</span>
                    <div class="risk-bar">
                        <div class="risk-fill" style="width: ${getRiskPercentage(
                          level,
                          substanceType
                        )}%"></div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="detail-section">
            <h3><i class="fas fa-heartbeat"></i> Physiological Effects</h3>
            <div class="effects-list">
                ${getPhysiologicalEffects(substanceType, level)
                  .map(
                    (effect) =>
                      `<div class="effect-item">
                        <i class="fas fa-dot-circle"></i>
                        <span>${effect}</span>
                    </div>`
                  )
                  .join("")}
            </div>
        </div>
        
        <div class="detail-actions">
            <button class="detail-btn secondary" onclick="jobDetailModal.style.display = 'none'">
                <i class="fas fa-times"></i>
                Close
            </button>
            ${
              getLevelRisk(level, substanceType) === "critical" ||
              getLevelRisk(level, substanceType) === "high"
                ? `
                <button class="detail-btn primary" onclick="console.log('Authorize Treatment clicked for:', '${substanceType}'); jobDetailModal.style.display = 'none'; showJobTreatmentConfirmation('${substanceType}')">
                    <i class="fas fa-syringe"></i>
                    Authorize Treatment
                </button>
            `
                : ""
            }
        </div>
    `;

  if (isCompactMode) {
    jobDetailModal.classList.add("compact-modal");
  } else {
    jobDetailModal.classList.remove("compact-modal");
  }

  jobDetailModal.style.display = "block";
}

function showJobTreatmentConfirmation(substanceType) {
  if (!currentSubject) {
    console.error("No current subject selected");
    return;
  }

  const config = configData?.Addictions?.[substanceType];
  if (!config) {
    console.error("No config found for substance:", substanceType);
    return;
  }

  const treatmentSubstanceElement =
    document.getElementById("treatmentSubstance");
  const treatmentSubjectElement = document.getElementById("treatmentSubject");

  if (!treatmentSubstanceElement || !treatmentSubjectElement) {
    console.error("Treatment modal elements not found");
    return;
  }

  treatmentSubstanceElement.textContent =
    config.displayName || config.name || substanceType;
  treatmentSubjectElement.textContent = currentSubject.name;

  if (treatmentModal) {
    treatmentModal.dataset.substanceType = substanceType;
    treatmentModal.dataset.patientName = currentSubject.name;

    if (isCompactMode) {
      treatmentModal.classList.add("compact-modal");
    } else {
      treatmentModal.classList.remove("compact-modal");
    }

    treatmentModal.style.display = "block";
  } else {
    console.error("Treatment modal not found");
  }
}

function executeJobTreatment() {
  const substanceType = treatmentModal.dataset.substanceType;
  const patientName = treatmentModal.dataset.patientName;

  if (!substanceType || !patientName) {
    console.error("Missing substance type or patient name for treatment");
    return;
  }

  fetch(`https://envi-addictions/authorizeTreatment`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      patientName: patientName,
      substanceType: substanceType,
    }),
  })
    .then((response) => {})
    .catch((error) => {
      console.error("Treatment authorization failed:", error);
    });

  treatmentModal.style.display = "none";
}

function showCommitmentConfirmation() {
  if (!currentSubject) return;

  const summaryElement = document.getElementById("commitmentSubjectSummary");
  summaryElement.innerHTML = `
        <div class="subject-summary">
            <h4>${currentSubject.name}</h4>
            <p>Severe addictions detected: ${
              currentSubject.severeAddictions?.length || "Unknown"
            }</p>
            ${
              currentSubject.severeAddictions?.length > 0
                ? `
                <ul>
                    ${currentSubject.severeAddictions
                      .map(
                        (addiction) =>
                          `<li>${addiction.name} - Level: ${addiction.level} (${addiction.riskLevel})</li>`
                      )
                      .join("")}
                </ul>
            `
                : "<p>Patient requires involuntary commitment based on blood test results.</p>"
            }
        </div>
    `;

  commitmentModal.dataset.patientName = currentSubject.name;

  if (isCompactMode) {
    commitmentModal.classList.add("compact-modal");
  } else {
    commitmentModal.classList.remove("compact-modal");
  }

  commitmentModal.style.display = "block";
}

function executeCommitment() {
  const patientName = commitmentModal.dataset.patientName;

  if (!patientName) {
    console.error("No patient name found for commitment");
    return;
  }

  fetch(`https://envi-addictions/commitToRehab`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      patientName: patientName,
      patientId: null,
    }),
  })
    .then((response) => {
      showNotification(
        "Commitment Initiated",
        `Searching for ${patientName} nearby...`,
        "info",
        5000
      );
    })
    .catch((error) => {
      console.error("Failed to commit patient:", error);
      showNotification(
        "Error",
        "Failed to process commitment request",
        "error"
      );
    });

  commitmentModal.style.display = "none";
}

if (jobCloseBtn) {
  jobCloseBtn.addEventListener("click", closeJobUI);
}

if (backToSelectionBtn) {
  backToSelectionBtn.addEventListener("click", () => {
    bloodTestingPanel.style.display = "none";
    bloodResultsPanel.style.display = "none";
    bloodHistoryPanel.style.display = "none";

    subjectSelectionPanel.style.display = "flex";

    updateBloodVialsGrid(currentPlayers);
  });
}

if (backToSelectionFromResultsBtn) {
  backToSelectionFromResultsBtn.addEventListener("click", () => {
    bloodTestingPanel.style.display = "none";
    bloodResultsPanel.style.display = "none";
    bloodHistoryPanel.style.display = "none";

    subjectSelectionPanel.style.display = "flex";

    fetch(`https://envi-addictions/refreshBloodVials`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({}),
    });

    updateBloodVialsGrid(currentPlayers);
  });
}

if (backToSelectionFromHistoryBtn) {
  backToSelectionFromHistoryBtn.addEventListener("click", () => {
    bloodTestingPanel.style.display = "none";
    bloodResultsPanel.style.display = "none";
    bloodHistoryPanel.style.display = "none";

    subjectSelectionPanel.style.display = "flex";

    fetch(`https://envi-addictions/refreshBloodVials`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({}),
    });

    updateBloodVialsGrid(currentPlayers);
  });
}

if (jobModalClose) {
  jobModalClose.addEventListener("click", () => {
    jobDetailModal.style.display = "none";
  });
}

if (treatmentModalClose) {
  treatmentModalClose.addEventListener("click", () => {
    treatmentModal.style.display = "none";
  });
}

if (commitmentClose) {
  commitmentClose.addEventListener("click", () => {
    commitmentModal.style.display = "none";
  });
}

const treatmentConfirm = document.getElementById("treatmentConfirm");
const treatmentCancel = document.getElementById("treatmentCancel");

if (treatmentConfirm) {
  treatmentConfirm.addEventListener("click", executeJobTreatment);
}

if (treatmentCancel) {
  treatmentCancel.addEventListener("click", () => {
    treatmentModal.style.display = "none";
  });
}

const commitmentConfirm = document.getElementById("commitmentConfirm");
const commitmentCancel = document.getElementById("commitmentCancel");

if (commitmentConfirm) {
  commitmentConfirm.addEventListener("click", executeCommitment);
}

if (commitmentCancel) {
  commitmentCancel.addEventListener("click", () => {
    commitmentModal.style.display = "none";
  });
}

document.addEventListener("DOMContentLoaded", function () {
  setupEventListeners();
  updateDateTime();
  setInterval(updateDateTime, 1000);
  initializeViewMode();
});

function setupEventListeners() {
  closeBtn.addEventListener("click", closeUI);
  modalClose.addEventListener("click", closeModal);

  confirmationClose.addEventListener("click", closeConfirmationModal);
  confirmationCancel.addEventListener("click", closeConfirmationModal);
  confirmationConfirm.addEventListener("click", executeConfirmedAction);

  detailModal.addEventListener("click", function (e) {
    if (e.target === detailModal) {
      closeModal();
    }
  });

  confirmationModal.addEventListener("click", function (e) {
    if (e.target === confirmationModal) {
      closeConfirmationModal();
    }
  });

  if (jobDetailModal) {
    jobDetailModal.addEventListener("click", function (e) {
      if (e.target === jobDetailModal) {
        jobDetailModal.style.display = "none";
      }
    });
  }

  if (treatmentModal) {
    treatmentModal.addEventListener("click", function (e) {
      if (e.target === treatmentModal) {
        treatmentModal.style.display = "none";
      }
    });
  }

  if (commitmentModal) {
    commitmentModal.addEventListener("click", function (e) {
      if (e.target === commitmentModal) {
        commitmentModal.style.display = "none";
      }
    });
  }

  const detoxBtn = document.getElementById("detoxBtn");
  if (detoxBtn) {
    detoxBtn.addEventListener("click", () => showDetoxConfirmation());
  }

  document.addEventListener(
    "keydown",
    function (e) {
      if (e.key === "Escape") {
        if (jobDetailModal && jobDetailModal.style.display === "block") {
          jobDetailModal.style.display = "none";
        } else if (treatmentModal && treatmentModal.style.display === "block") {
          treatmentModal.style.display = "none";
        } else if (
          commitmentModal &&
          commitmentModal.style.display === "block"
        ) {
          commitmentModal.style.display = "none";
        } else if (confirmationModal.style.display === "block") {
          closeConfirmationModal();
        } else if (detailModal.style.display === "block") {
          closeModal();
        } else if (stomachPumpVisible) {
          if (pumpAnalysisInProgress) {
            const currentTime = Date.now();
            if (currentTime - lastAnalysisWarningTime > 2000) {
              lastAnalysisWarningTime = currentTime;
              showNotification(
                "Procedure in Progress",
                "Please wait for the stomach pump procedure to complete before closing",
                "warning",
                3000
              );
            }
            return;
          }
          closeStomachPumpUI();
        } else if (paintingVisible) {
          closePaintingUI();
        } else if (memoryVisible) {
          closeMemoryUI();
        } else if (jobUIVisible) {
          if (analysisInProgress) {
            const currentTime = Date.now();
            if (currentTime - lastAnalysisWarningTime > 2000) {
              lastAnalysisWarningTime = currentTime;
              showNotification(
                "Analysis in Progress",
                "Please wait for the blood analysis to complete before closing",
                "warning",
                3000
              );
            }
            return;
          }
          closeJobUI();
        } else if (isUIVisible) {
          closeUI();
        }
      }

      if ((e.key === "Alt" && e.location === 1) || e.code === "AltLeft") {
        e.preventDefault();
        e.stopPropagation();

        if (isCompactMode && (isUIVisible || jobUIVisible || paintingVisible)) {
          fetch(`https://envi-addictions/toggleNuiFocus`, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({}),
          })
            .then((response) => {
              return response.text();
            })
            .then((data) => {})
            .catch((error) => {
              console.error("Failed to toggle NUI focus:", error);
            });
        } else {
        }
      }
    },
    true
  );

  jobCloseBtn?.addEventListener("click", closeJobUI);
  backToSelectionBtn?.addEventListener("click", () => {
    bloodTestingPanel.style.display = "none";
    bloodResultsPanel.style.display = "none";
    bloodHistoryPanel.style.display = "none";

    subjectSelectionPanel.style.display = "flex";

    updateBloodVialsGrid(currentPlayers);
  });
  backToSelectionFromResultsBtn?.addEventListener("click", () => {
    bloodTestingPanel.style.display = "none";
    bloodResultsPanel.style.display = "none";
    bloodHistoryPanel.style.display = "none";

    subjectSelectionPanel.style.display = "flex";

    fetch(`https://envi-addictions/refreshBloodVials`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({}),
    });

    updateBloodVialsGrid(currentPlayers);
  });
  backToSelectionFromHistoryBtn?.addEventListener("click", () => {
    bloodTestingPanel.style.display = "none";
    bloodResultsPanel.style.display = "none";
    bloodHistoryPanel.style.display = "none";

    subjectSelectionPanel.style.display = "flex";

    fetch(`https://envi-addictions/refreshBloodVials`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({}),
    });

    updateBloodVialsGrid(currentPlayers);
  });

  document
    .getElementById("viewHistory")
    ?.addEventListener("click", showBloodTestHistory);

  document.getElementById("refreshSubjects")?.addEventListener("click", () => {
    fetch(`https://envi-addictions/refreshBloodVials`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({}),
    });
  });

  document
    .getElementById("viewToggleBtn")
    ?.addEventListener("click", toggleViewMode);

  document
    .getElementById("jobViewToggleBtn")
    ?.addEventListener("click", toggleViewMode);
}

window.addEventListener("message", function (event) {
  const data = event.data;

  switch (data.action) {
    case "showUI":
      configData = data.config || {};
      showUI(data.addictions || {});
      break;
    case "hideUI":
      closeUI();
      break;
    case "updateAddictions":
      configData = data.config || {};
      updateAddictions(data.addictions || {});
      updateAllCardColors();
      break;
    case "showNotification":
      showNotification(data.title, data.message, data.type, data.duration);
      break;
    case "showJobUI":
      configData = data.config || {};
      showJobUI(data.players || [], data.testMode || false);
      updateAllCardColors();
      break;
    case "hideJobUI":
      closeJobUI();
      break;
    case "showStomachPumpUI":
      configData = data.config || {};
      showStomachPumpUI(data.overdosedPatients || []);
      break;
    case "hideStomachPumpUI":
      closeStomachPumpUI();
      break;
    case "updateOverdosedPatients":
      currentOverdosedPatients = data.overdosedPatients || [];
      updateOverdosedPatientsGrid(currentOverdosedPatients);
      break;
    case "showFinalCommitConfirmation":
      showFinalCommitConfirmationModal(data.playerData);
      break;
    case "closeFinalCommitModal":
      closeFinalCommitModal();
      break;
    case "showCountdownTimer":
      showCountdownTimer(data.options || {});
      if (data.endTime) {
        updateCountdownTimer(data.endTime, data.totalTime);
      }
      break;
    case "hideCountdownTimer":
      hideCountdownTimer();
      break;
    case "updateCountdownTimer":
      updateCountdownTimer(data.endTime, data.totalTime);
      break;
    case "reduceCountdownTime":
      reduceCountdownTime(data.reductionMs || 0);
      break;
    case "showPaintingUI":
      configData = data.config || {};
      showPaintingUI(data.options || {});
      window.paintingStartTime = Date.now();
      break;
    case "hidePaintingUI":
      closePaintingUI();
      break;
    case "showPuzzleUI":
      configData = data.config || {};
      showPuzzleUI(data.options || {});
      window.puzzleStartTime = Date.now();
      break;
    case "hidePuzzleUI":
      closePuzzleUI();
      break;
    case "showMemoryUI":
      configData = data.config || {};
      showMemoryUI(data.options || {});
      window.memoryStartTime = Date.now();
      break;
    case "hideMemoryUI":
      closeMemoryUI();
      break;
  }
});

function showUI(addictions) {
  addictionData = addictions;
  isUIVisible = true;
  addictionUI.style.display = "block";

  if (!isCompactMode) {
    document.body.style.overflow = "hidden";
  }

  updateViewMode();

  updateAddictions(addictions);
  updateOverallStats();
  updateAllCardColors();

  addictionUI.style.opacity = "0";
  addictionUI.style.transform = "scale(0.9)";

  setTimeout(() => {
    addictionUI.style.transition = "all 0.3s ease";
    addictionUI.style.opacity = "1";
    addictionUI.style.transform = "scale(1)";
  }, 50);
}

function closeUI() {
  isUIVisible = false;

  const resourceName = "envi-addictions";
  const url = `https://${resourceName}/closeUI`;

  fetch(url, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
    },
    body: JSON.stringify({}),
  })
    .then((response) => {
      return response.text();
    })
    .then((data) => {})
    .catch((err) => {
      console.error("CloseUI fetch failed:", err);
    });

  addictionUI.style.transition = "all 0.3s ease";
  addictionUI.style.opacity = "0";
  addictionUI.style.transform = "scale(0.9)";

  setTimeout(() => {
    addictionUI.style.display = "none";
    if (!isCompactMode) {
      document.body.style.overflow = "auto";
    }
  }, 300);
}

function updateAddictions(addictions) {
  addictionData = addictions;
  addictionsGrid.innerHTML = "";

  const activeAddictions = {};
  if (addictions) {
    Object.entries(addictions).forEach(([substanceType, data]) => {
      const points = data.points || 0;

      if (points > 0) {
        activeAddictions[substanceType] = data;
      }
    });
  }

  if (Object.keys(activeAddictions).length === 0) {
    const emptyStateDiv = document.createElement("div");
    emptyStateDiv.className = "empty-state";

    if (isCompactMode) {
      emptyStateDiv.style.cssText = `
                padding: 1.5vw 1.2vw !important;
                border-radius: 1vw !important;
            `;
    }

    emptyStateDiv.innerHTML = `
            <div class="empty-icon" ${
              isCompactMode
                ? 'style="width: 3vw !important; height: 3vw !important; font-size: 1.4vw !important; margin-bottom: 0.6vw !important; box-shadow: 0 0.4vw 1vw rgba(100, 200, 255, 0.4) !important;"'
                : ""
            }>
                <i class="fas fa-shield-alt"></i>
            </div>
            <h3 ${
              isCompactMode
                ? 'style="font-size: 1vw !important; margin-bottom: 0.3vw !important;"'
                : ""
            }>No Active Addictions</h3>
            <p ${
              isCompactMode ? 'style="font-size: 0.7vw !important;"' : ""
            }>Your neural pathways are currently stable</p>
        `;
    addictionsGrid.appendChild(emptyStateDiv);
    return;
  }

  Object.entries(activeAddictions).forEach(([substanceType, data]) => {
    const card = createAddictionCard(substanceType, data);
    addictionsGrid.appendChild(card);
  });
}

function createAddictionCard(substanceType, data) {
  const card = document.createElement("div");
  card.className = `addiction-card ${substanceType}`;

  const displayName = getSubstanceName(substanceType);
  const icon = getSubstanceIcon(substanceType);
  const level = data.currentLevel || "None";
  const points = data.points || 0;

  const maxPossiblePoints = getMaxPossiblePoints(substanceType);
  const addictionLevelPercentage =
    maxPossiblePoints > 0
      ? Math.min((points / maxPossiblePoints) * 100, 100)
      : 0;

  const cravingIntensity = data.cravingIntensity || 0;

  const riskLevel = getLevelRisk(level, substanceType);

  card.innerHTML = `
        <div class="addiction-header">
            <div class="addiction-name">
                <div class="addiction-icon">
                    <i class="${icon}"></i>
                </div>
                ${displayName}
            </div>
            <div class="addiction-level level-${riskLevel}">
                ${level}
            </div>
        </div>
        
        <div class="progress-section">
            <div class="progress-label addiction-level-section">
                <span class="progress-text">Addiction Level</span>
                <span class="progress-percentage">${Math.round(
                  addictionLevelPercentage
                )}%</span>
            </div>
            <div class="progress-bar${
              addictionLevelPercentage > 0 ? " has-progress" : ""
            }">
                <div class="progress-fill" style="width: ${addictionLevelPercentage}%"></div>
            </div>
        </div>
        
        <div class="progress-section">
            <div class="progress-label">
                <span class="progress-text">Craving Intensity</span>
                <span class="progress-percentage">${Math.round(
                  cravingIntensity
                )}%</span>
            </div>
            <div class="progress-bar craving-bar${
              cravingIntensity > 0 ? " has-progress" : ""
            }">
                <div class="progress-fill craving-fill" style="width: ${cravingIntensity}%"></div>
            </div>
        </div>
        
        <div class="addiction-stats">
            <div class="stat-item">
                <div class="stat-item-label">Units Consumed</div>
                <div class="stat-item-value">${points}</div>
            </div>
            <div class="stat-item">
                <div class="stat-item-label">Risk Level</div>
                <div class="stat-item-value">${getLevelRisk(
                  level,
                  substanceType
                ).toUpperCase()}</div>
            </div>
        </div>
    `;

  card.addEventListener("click", () =>
    showAddictionDetails(substanceType, data)
  );

  applySubstanceColors(card, substanceType);

  return card;
}

function showAddictionDetails(substanceType, data) {
  const displayName = getSubstanceName(substanceType);
  const level = data.currentLevel || "None";
  const points = data.points || 0;

  modalTitle.textContent = `${displayName} - Detailed Analysis`;

  modalBody.innerHTML = `
        <div class="detail-section">
            <h3><i class="fas fa-chart-line"></i> Current Status</h3>
            <div class="detail-stats">
                <div class="detail-stat">
                    <span class="detail-label">Addiction Level:</span>
                    <span class="detail-value">${level}</span>
                </div>
                <div class="detail-stat">
                    <span class="detail-label">Addiction Points:</span>
                    <span class="detail-value">${points}</span>
                </div>
            </div>
        </div>
        
        <div class="detail-section">
            <h3><i class="fas fa-exclamation-triangle"></i> Risk Assessment</h3>
            <div class="risk-assessment">
                <div class="risk-item">
                    <span class="risk-label">Health Impact:</span>
                    <div class="risk-bar">
                        <div class="risk-fill" style="width: ${getRiskPercentage(
                          level,
                          substanceType
                        )}%"></div>
                    </div>
                </div>
                <div class="risk-item">
                    <span class="risk-label">Mental Impact:</span>
                    <div class="risk-bar">
                        <div class="risk-fill" style="width: ${getRiskPercentage(
                          level,
                          substanceType
                        )}%"></div>
                    </div>
                </div>
                <div class="risk-item">
                    <span class="risk-label">Social Impact:</span>
                    <div class="risk-bar">
                        <div class="risk-fill" style="width: ${getRiskPercentage(
                          level,
                          substanceType
                        )}%"></div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="detail-section">
            <h3><i class="fas fa-heartbeat"></i> Physiological Effects</h3>
            <div class="effects-list">
                ${getPhysiologicalEffects(substanceType, level)
                  .map(
                    (effect) =>
                      `<div class="effect-item">
                        <i class="fas fa-dot-circle"></i>
                        <span>${effect}</span>
                    </div>`
                  )
                  .join("")}
            </div>
        </div>
        
        <div class="detail-actions">
            <button class="detail-btn primary" onclick="showTreatmentConfirmation('${substanceType}')">
                <i class="fas fa-medkit"></i>
                Request Treatment
            </button>
        </div>
    `;

  if (isCompactMode) {
    detailModal.classList.add("compact-modal");
  } else {
    detailModal.classList.remove("compact-modal");
  }

  detailModal.style.display = "block";
}

function closeModal() {
  detailModal.style.display = "none";
}

function updateOverallStats() {
  let totalAddictions = 0;
  let highestRisk = "LOW";

  Object.entries(addictionData).forEach(([type, data]) => {
    const level = data.currentLevel || "None";
    const points = data.points || 0;

    if (points > 0) {
      totalAddictions++;

      const risk = getLevelRisk(level, type);
      if (risk === "critical") highestRisk = "CRITICAL";
      else if (risk === "high" && highestRisk !== "CRITICAL")
        highestRisk = "HIGH";
      else if (risk === "medium" && !["HIGH", "CRITICAL"].includes(highestRisk))
        highestRisk = "MEDIUM";
    }
  });

  const mentalState = document.getElementById("mentalState");
  if (totalAddictions === 0) {
    mentalState.textContent = "STABLE";
    mentalState.style.color = "#64ff64";
  } else if (totalAddictions <= 2 && highestRisk === "LOW") {
    mentalState.textContent = "FAIR";
    mentalState.style.color = "#ffff64";
  } else {
    mentalState.textContent = "UNSTABLE";
    mentalState.style.color = "#ff6464";
  }

  const riskLevel = document.getElementById("riskLevel");
  riskLevel.textContent = highestRisk;
  riskLevel.style.color = getRiskColor(highestRisk);
}

function getSubstanceName(substanceType) {
  return configData?.Addictions?.[substanceType]?.displayName || substanceType;
}

function getSubstanceIcon(substanceType) {
  return configData?.Addictions?.[substanceType]?.icon || "fas fa-pills";
}

function getLevelRisk(level, substanceType = null) {
  if (
    substanceType &&
    configData?.Addictions?.[substanceType]?.levels?.[level]?.riskLevel
  ) {
    return configData.Addictions[substanceType].levels[level].riskLevel;
  }

  for (const [subType, substanceConfig] of Object.entries(
    configData?.Addictions || {}
  )) {
    const levelData = substanceConfig.levels?.[level];
    if (levelData?.riskLevel) {
      return levelData.riskLevel;
    }
  }
  return "none";
}

function getPhysiologicalEffects(substanceType, level) {
  return (
    configData?.Addictions?.[substanceType]?.levels?.[level]
      ?.physiologicalEffects || ["Unknown effects"]
  );
}

function getMaxPointsForLevel(substanceType, level) {
  const addictionConfig = configData?.Addictions?.[substanceType];
  if (!addictionConfig) return 100;

  const levelData = addictionConfig.levels?.[level];
  return levelData?.threshold || 100;
}

function getMaxPossiblePoints(substanceType) {
  const addictionConfig = configData?.Addictions?.[substanceType];
  if (!addictionConfig || !addictionConfig.levels) return 100;

  let maxPoints = 0;
  for (const [levelName, levelData] of Object.entries(addictionConfig.levels)) {
    if (levelData.threshold && levelData.threshold > maxPoints) {
      maxPoints = levelData.threshold;
    }
  }

  return maxPoints || 100;
}

function getCravingInterval(substanceType, level) {
  const addictionConfig = configData?.Addictions?.[substanceType];
  if (!addictionConfig) return 60;

  const levelData = addictionConfig.levels?.[level];
  return levelData?.cravings?.every || 60;
}

function showNotification(title, message, type = "info", duration = 5000) {
  const notification = document.createElement("div");
  notification.className = `notification ${type}`;

  notification.innerHTML = `
        <div class="notification-title">${title}</div>
        <div class="notification-message">${message}</div>
    `;

  notificationsContainer.appendChild(notification);

  setTimeout(() => {
    notification.style.animation = "slideOut 0.3s ease";
    setTimeout(() => {
      if (notification.parentNode) {
        notification.parentNode.removeChild(notification);
      }
    }, 300);
  }, duration);

  notification.addEventListener("click", () => {
    notification.style.animation = "slideOut 0.3s ease";
    setTimeout(() => {
      if (notification.parentNode) {
        notification.parentNode.removeChild(notification);
      }
    }, 300);
  });
}

function updateDateTime() {
  const now = new Date();
  const timeString = now.toLocaleTimeString();
}

function formatTime(minutes) {
  if (minutes < 60) {
    return `${minutes}min`;
  } else if (minutes < 1440) {
    const hours = Math.floor(minutes / 60);
    const mins = minutes % 60;
    return `${hours}h ${mins}min`;
  } else {
    const days = Math.floor(minutes / 1440);
    const hours = Math.floor((minutes % 1440) / 60);
    return `${days}d ${hours}h`;
  }
}

function getRiskColor(risk) {
  switch (risk) {
    case "LOW":
      return "#64ff64";
    case "MEDIUM":
      return "#ffff64";
    case "HIGH":
      return "#ff9664";
    case "CRITICAL":
      return "#ff6464";
    default:
      return "#ffffff";
  }
}

function getRiskPercentage(level, substanceType) {
  const riskLevel = getLevelRisk(level, substanceType);
  const baseRisk = {
    none: 0,
    low: 25,
    medium: 50,
    high: 75,
    critical: 100,
  };

  return baseRisk[riskLevel] || 0;
}

function requestDetox() {
  showDetoxConfirmation();
}

function requestTreatment(substanceType) {
  showTreatmentConfirmation(substanceType);
}

function showDetoxConfirmation() {
  const cost = configData?.RehabSettings?.detoxCost || 30000;
  const duration = configData?.RehabSettings?.timeForDetox || 30;

  confirmationTitle.textContent = "Full Detox Treatment";
  confirmationCost.textContent = `$${cost.toLocaleString()}`;
  confirmationDuration.textContent = `${duration} minutes`;

  pendingAction = "detox";
  pendingData = null;

  if (isCompactMode) {
    confirmationModal.classList.add("compact-modal");
  } else {
    confirmationModal.classList.remove("compact-modal");
  }

  confirmationModal.style.display = "block";
}

function showTreatmentConfirmation(substanceType) {
  const config = configData?.Addictions?.[substanceType];
  if (!config) return;

  const cost = config.treatmentCost || 5000;
  const duration = config.treatmentDuration || 10;

  confirmationTitle.textContent = `Treatment Confirmation - ${config.displayName}`;
  confirmationDuration.textContent = `${duration} minutes`;

  pendingAction = "treatment";
  pendingData = substanceType;

  fetch(`https://envi-addictions/checkAuthorizedTreatment`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      substanceType: substanceType,
    }),
  })
    .then((response) => response.json())
    .then((data) => {
      if (data && data.isFree) {
        confirmationCost.innerHTML =
          '<span style="color: #64ff64; font-weight: bold; font-size: 1.1em;">FREE</span>';
      } else {
        confirmationCost.textContent = `$${cost.toLocaleString()}`;
      }
    })
    .catch((error) => {
      console.error("Failed to check authorized treatment:", error);
      confirmationCost.textContent = `$${cost.toLocaleString()}`;
    });

  if (isCompactMode) {
    confirmationModal.classList.add("compact-modal");
  } else {
    confirmationModal.classList.remove("compact-modal");
  }

  confirmationModal.style.display = "block";
}

function closeConfirmationModal() {
  confirmationModal.style.display = "none";
  pendingAction = null;
  pendingData = null;
}

function executeConfirmedAction() {
  if (pendingAction === "detox") {
    executeDetox();
  } else if (pendingAction === "treatment" && pendingData) {
    executeTreatment(pendingData);
  }

  closeConfirmationModal();
}

function executeDetox() {
  fetch(`https://envi-addictions/requestDetox`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
    },
    body: JSON.stringify({}),
  });
}

function executeTreatment(substanceType) {
  const resourceName = "envi-addictions";

  fetch(`https://${resourceName}/requestTreatment`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
    },
    body: JSON.stringify({ substance: substanceType }),
  });

  closeModal();
}

function getRiskLevel(level, substanceType = null) {
  const addiction = config?.Addictions?.[substanceType];
  if (!addiction || !addiction.levels || !addiction.levels[level]) {
    return "Low";
  }

  return addiction.levels[level].riskLevel || "Low";
}

let bloodTestHistory = [];

function showBloodTestHistory() {
  subjectSelectionPanel.style.display = "none";
  bloodTestingPanel.style.display = "none";
  bloodResultsPanel.style.display = "none";
  bloodHistoryPanel.style.display = "block";

  loadBloodTestHistory();
}

function loadBloodTestHistory() {
  fetch(`https://envi-addictions/getBloodTestHistory`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({}),
  })
    .then((response) => response.json())
    .then((history) => {
      bloodTestHistory = history;
      updateHistoryDisplay();
    })
    .catch((error) => {
      console.error("Failed to load blood test history:", error);
      updateHistoryDisplay();
    });
}

function updateHistoryDisplay() {
  const totalTests = bloodTestHistory.length;
  const highRiskTests = bloodTestHistory.filter(
    (record) => record.risk_level === "HIGH"
  ).length;

  totalTestsElement.textContent = totalTests;
  highRiskCasesElement.textContent = highRiskTests;

  historyGrid.innerHTML = "";

  if (bloodTestHistory.length === 0) {
    historyGrid.innerHTML = `
            <div class="history-empty">
                <div class="empty-icon">
                    <i class="fas fa-history"></i>
                </div>
                <h3>No Test History</h3>
                <p>Blood test results will appear here once analyses are completed</p>
            </div>
        `;
    return;
  }

  bloodTestHistory.forEach((record) => {
    const historyCard = createHistoryCard(record);
    historyGrid.appendChild(historyCard);
  });
}

function createHistoryCard(record) {
  const card = document.createElement("div");
  const riskClass = record.risk_level.toLowerCase();
  card.className = `history-record ${riskClass}-risk`;

  const testDate = new Date(record.test_date);
  const dateString = testDate.toLocaleDateString();
  const timeString = testDate.toLocaleTimeString();

  const canCommit = record.severe_addictions > 0;

  card.innerHTML = `
        <div class="record-header">
            <div class="patient-info">
                <h4>${record.patient_name}</h4>
                <div class="patient-id">ID: ${record.patient_id}</div>
            </div>
            <div class="test-date">
                ${dateString}<br>${timeString}
            </div>
        </div>
        
        <div class="record-stats">
            <div class="record-stat">
                <div class="record-stat-label">Mental State</div>
                <div class="record-stat-value">
                    <span class="mental-state ${record.mental_state.toLowerCase()}">${
    record.mental_state
  }</span>
                </div>
            </div>
            <div class="record-stat">
                <div class="record-stat-label">Risk Level</div>
                <div class="record-stat-value">
                    <span class="risk-level ${record.risk_level.toLowerCase()}">${
    record.risk_level
  }</span>
                </div>
            </div>
        </div>
        
        <div class="addiction-summary">
            <div class="record-stat-label">Addictions: ${
              record.total_addictions
            } total, ${record.severe_addictions} severe</div>
        </div>
        
        <div class="record-actions">
            <button class="record-action-btn" onclick="viewHistoryDetails('${
              record.id
            }')">
                <i class="fas fa-eye"></i>
                View Details
            </button>
            ${
              canCommit
                ? `
                <button class="record-action-btn commit-btn" onclick="commitFromHistory('${record.patient_id}', '${record.patient_name}')">
                    <i class="fas fa-gavel"></i>
                    Commit to Rehab
                </button>
            `
                : ""
            }
        </div>
        
        <div class="tested-by">Tested by: ${record.tested_by}</div>
    `;

  return card;
}

function viewHistoryDetails(recordId) {
  const record = bloodTestHistory.find((r) => r.id == recordId);
  if (!record) return;

  showHistoryDetailModal(record);
}

function showHistoryDetailModal(record) {
  const modal = document.getElementById("jobDetailModal");
  const modalTitle = document.getElementById("jobModalTitle");
  const modalBody = document.getElementById("jobModalBody");

  modalTitle.textContent = `Medical Assessment - ${record.patient_name}`;

  const addictionsData = record.addictions_data || {};
  const hasAddictions = Object.keys(addictionsData).some(
    (key) =>
      addictionsData[key]?.currentLevel &&
      addictionsData[key]?.currentLevel !== "None" &&
      addictionsData[key]?.points > 0
  );

  let modalContent = `
        <div class="detail-section">
            <h3><i class="fas fa-chart-line"></i> Current Status</h3>
            <div class="detail-stats">
                <div class="detail-stat">
                    <span class="detail-label">Addiction Level:</span>
                    <span class="detail-value">${
                      hasAddictions ? "Active Addictions Detected" : "None"
                    }</span>
                </div>
                <div class="detail-stat">
                    <span class="detail-label">Addiction Points:</span>
                    <span class="detail-value">${Object.values(
                      addictionsData
                    ).reduce(
                      (total, data) => total + (data?.points || 0),
                      0
                    )}</span>
                </div>
                <div class="detail-stat">
                    <span class="detail-label">Risk Assessment:</span>
                    <span class="detail-value">${record.risk_level}</span>
                </div>
            </div>
        </div>
        
        <div class="detail-section">
            <h3><i class="fas fa-exclamation-triangle"></i> Risk Assessment</h3>
            <div class="detail-stats">
                <div class="detail-stat">
                    <span class="detail-label">Overall Risk:</span>
                    <span class="detail-value risk-level ${record.risk_level.toLowerCase()}">${
    record.risk_level
  }</span>
                </div>
                <div class="detail-stat">
                    <span class="detail-label">Mental State:</span>
                    <span class="detail-value mental-state ${record.mental_state.toLowerCase()}">${
    record.mental_state
  }</span>
                </div>
                <div class="detail-stat">
                    <span class="detail-label">Severe Addictions:</span>
                    <span class="detail-value">${record.severe_addictions} of ${
    record.total_addictions
  }</span>
                </div>
            </div>
        </div>
    `;

  if (hasAddictions) {
    modalContent += `
            <div class="detail-section">
                <h3><i class="fas fa-pills"></i> Detected Substances</h3>
                <div class="effects-list">
        `;

    for (const [substanceType, data] of Object.entries(addictionsData)) {
      if (
        data?.currentLevel &&
        data?.currentLevel !== "None" &&
        data?.points > 0
      ) {
        const substanceName = getSubstanceName(substanceType);
        const riskLevel = getLevelRisk(data.currentLevel, substanceType);
        const riskColor = getRiskColor(riskLevel);

        modalContent += `
                    <div class="effect-item">
                        <i class="fas fa-circle" style="color: ${riskColor}"></i>
                        <div class="effect-details">
                            <strong>${substanceName}</strong>
                            <span>Level: ${data.currentLevel} (${data.points} points)</span>
                            <span>Risk: ${riskLevel}</span>
                        </div>
                    </div>
                `;
      }
    }

    modalContent += `
                </div>
            </div>
        `;
  } else {
    modalContent += `
            <div class="detail-section">
                <h3><i class="fas fa-check-circle"></i> Physiological Effects</h3>
                <div class="effects-list">
                    <div class="effect-item">
                        <i class="fas fa-circle" style="color: #64ff64"></i>
                        <span>No active addictions detected</span>
                    </div>
                </div>
            </div>
        `;
  }

  modalContent += `
        <div class="detail-section">
            <h3><i class="fas fa-info-circle"></i> Test Information</h3>
            <div class="detail-stats">
                <div class="detail-stat">
                    <span class="detail-label">Test Date:</span>
                    <span class="detail-value">${new Date(
                      record.test_date
                    ).toLocaleString()}</span>
                </div>
                <div class="detail-stat">
                    <span class="detail-label">Tested By:</span>
                    <span class="detail-value">${record.tested_by}</span>
                </div>
                <div class="detail-stat">
                    <span class="detail-label">Patient ID:</span>
                    <span class="detail-value">${record.patient_id}</span>
                </div>
            </div>
        </div>
    `;

  modalBody.innerHTML = modalContent;

  if (isCompactMode) {
    modal.classList.add("compact-modal");
  } else {
    modal.classList.remove("compact-modal");
  }

  modal.style.display = "block";
}

function commitFromHistory(patientId, patientName) {
  fetch(`https://envi-addictions/commitToRehab`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      patientName: patientName,
      patientId: patientId,
    }),
  })
    .then((response) => {
      showNotification(
        "Commitment Initiated",
        `Searching for ${patientName} nearby...`,
        "info",
        5000
      );
    })
    .catch((error) => {
      showNotification(
        "Error",
        "Failed to process commitment request",
        "error"
      );
    });
}

function applySubstanceColors(card, substanceType) {
  const colors = configData?.Addictions?.[substanceType]?.colors;
  if (!colors) return;

  const iconElement = card.querySelector(".addiction-icon");
  if (iconElement && colors.icon) {
    iconElement.style.background = `linear-gradient(135deg, ${colors.icon.from}, ${colors.icon.to})`;
  }

  const progressElement = card.querySelector(".progress-fill");
  if (progressElement && colors.progress) {
    progressElement.style.background = `linear-gradient(90deg, ${colors.progress.from}, ${colors.progress.to})`;
  }
}

function updateAllCardColors() {
  const mainCards = document.querySelectorAll(
    "#addictionsGrid .addiction-card"
  );
  mainCards.forEach((card) => {
    const classList = Array.from(card.classList);
    const substanceType = classList.find(
      (cls) => cls !== "addiction-card" && configData?.Addictions?.[cls]
    );
    if (substanceType) {
      applySubstanceColors(card, substanceType);
    }
  });

  const jobCards = document.querySelectorAll("#resultsGrid .addiction-card");
  jobCards.forEach((card) => {
    const classList = Array.from(card.classList);
    const substanceType = classList.find(
      (cls) =>
        cls !== "addiction-card" &&
        cls !== "severe" &&
        cls !== "high-risk" &&
        configData?.Addictions?.[cls]
    );
    if (substanceType) {
      applySubstanceColors(card, substanceType);
    }
  });
}

function showFinalCommitConfirmationModal(playerData) {
  let finalCommitModal = document.getElementById("finalCommitModal");
  if (!finalCommitModal) {
    finalCommitModal = document.createElement("div");
    finalCommitModal.id = "finalCommitModal";
    finalCommitModal.className = "modal commitment-modal";
    finalCommitModal.innerHTML = `
            <div class="modal-content">
                <div class="modal-header">
                    <h2>Final Commitment Confirmation</h2>
                    <span class="modal-close" onclick="closeFinalCommitModal()">&times;</span>
                </div>
                <div class="modal-body">
                    <div class="commitment-warning">
                        <div class="warning-header">
                            <i class="fas fa-exclamation-triangle"></i>
                            <span>Patient Located Nearby</span>
                        </div>
                        <div class="warning-text">
                            You are about to commit a patient to involuntary rehabilitation. This action cannot be undone.
                        </div>
                    </div>
                    
                    <div class="patient-summary">
                        <h4 id="finalCommitPatientName"></h4>
                        <p>Distance: <span id="finalCommitDistance"></span> meters</p>
                        <p>This patient will be immediately transported to the rehabilitation facility.</p>
                    </div>
                </div>
                <div class="modal-footer commitment-actions">
                    <button class="commitment-btn cancel" onclick="cancelFinalCommit()">
                        <i class="fas fa-times"></i>
                        Cancel
                    </button>
                    <button class="commitment-btn confirm" onclick="confirmFinalCommit()">
                        <i class="fas fa-gavel"></i>
                        Commit to Rehab
                    </button>
                </div>
            </div>
        `;
    document.body.appendChild(finalCommitModal);
  }

  document.getElementById("finalCommitPatientName").textContent =
    playerData.name;
  document.getElementById("finalCommitDistance").textContent =
    playerData.distance.toFixed(1);

  finalCommitModal.dataset.playerSource = playerData.source;
  finalCommitModal.dataset.playerName = playerData.name;

  if (isCompactMode) {
    finalCommitModal.classList.add("compact-modal");
  } else {
    finalCommitModal.classList.remove("compact-modal");
  }

  finalCommitModal.style.display = "block";
}

function confirmFinalCommit() {
  const modal = document.getElementById("finalCommitModal");
  const playerSource = modal.dataset.playerSource;
  const playerName = modal.dataset.playerName;

  fetch(`https://envi-addictions/confirmFinalCommit`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      playerSource: parseInt(playerSource),
      playerName: playerName,
    }),
  });

  closeFinalCommitModal();
}

function cancelFinalCommit() {
  fetch(`https://envi-addictions/cancelFinalCommit`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({}),
  });

  closeFinalCommitModal();
}

function closeFinalCommitModal() {
  const modal = document.getElementById("finalCommitModal");
  if (modal) {
    modal.style.display = "none";
  }
}

function showStomachPumpUI(overdosedPatients = []) {
  stomachPumpVisible = true;
  initializeViewMode();

  currentOverdosedPatients = overdosedPatients || [];
  const stomachPumpContainer = document.getElementById("stomachPumpUI");
  const stomachPumpSelectionPanel = document.getElementById(
    "stomachPumpSelectionPanel"
  );
  const stomachPumpProcessPanel = document.getElementById(
    "stomachPumpProcessPanel"
  );
  const stomachPumpResultsPanel = document.getElementById(
    "stomachPumpResultsPanel"
  );

  stomachPumpContainer.style.display = "block";
  stomachPumpSelectionPanel.style.display = "flex";
  stomachPumpProcessPanel.style.display = "none";
  stomachPumpResultsPanel.style.display = "none";

  updateViewMode();
  updateOverdosedPatientsGrid(currentOverdosedPatients);
  setupStomachPumpEventListeners();
}

function closeStomachPumpUI() {
  if (!stomachPumpVisible) return;

  if (pumpAnalysisInProgress) {
    showNotification(
      "Procedure in Progress",
      "Please wait for the stomach pump procedure to complete before closing",
      "warning",
      3000
    );
    return;
  }

  stomachPumpVisible = false;
  currentOverdosedPatients = [];
  currentPumpPatient = null;

  const stomachPumpUI = document.getElementById("stomachPumpUI");
  stomachPumpUI.style.display = "none";

  fetch(`https://envi-addictions/closeStomachPumpUI`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({}),
  });
}

function updateOverdosedPatientsGrid(overdosedPatients) {
  const overdosedGrid = document.getElementById("overdosedGrid");
  if (!overdosedGrid) return;

  const criticalCount = overdosedPatients.filter(
    (p) => p.severity === "critical"
  ).length;
  const overdosedCountElement = document.getElementById("overdosedCount");
  const criticalCountElement = document.getElementById("criticalCount");

  if (overdosedCountElement)
    overdosedCountElement.textContent = overdosedPatients.length;
  if (criticalCountElement) criticalCountElement.textContent = criticalCount;

  overdosedGrid.innerHTML = "";

  if (overdosedPatients.length === 0) {
    overdosedGrid.innerHTML = `
            <div class="no-subjects">
                <i class="fas fa-procedures"></i>
                <h3>No Overdosed Patients</h3>
                <p>No patients requiring emergency stomach pump procedures at this time</p>
            </div>
        `;
    return;
  }

  overdosedPatients.forEach((patient) => {
    const patientCard = createOverdosedPatientCard(patient);
    overdosedGrid.appendChild(patientCard);
  });
}

function createOverdosedPatientCard(patient) {
  const card = document.createElement("div");
  card.className = `subject-card ${
    patient.severity === "critical" ? "severe-risk" : ""
  }`;
  card.onclick = () => startStomachPumpProcedure(patient);

  const statusIcon =
    patient.severity === "critical"
      ? "fa-exclamation-triangle"
      : "fa-procedures";
  const statusClass = patient.severity === "critical" ? "severe" : "normal";
  const statusText =
    patient.severity === "critical"
      ? "Critical Overdose - Immediate Action Required"
      : "Overdose Detected - Stomach Pump Recommended";

  const overdoseTime = patient.overdoseTime
    ? new Date(patient.overdoseTime * 1000).toLocaleTimeString()
    : "Unknown";

  card.innerHTML = `
        <div class="subject-header">
            <div class="subject-name">${patient.name}</div>
            <div class="subject-distance">${
              patient.distance
                ? patient.distance.toFixed(1) + "m away"
                : "Distance unknown"
            }</div>
        </div>
        <div class="subject-status">
            <div class="status-indicator ${statusClass}">
                <i class="fas ${statusIcon}"></i>
                <span>${statusText}</span>
            </div>
            <div class="addiction-count">
                Overdose detected: ${overdoseTime} | Substance: ${
    patient.overdoseSubstance || "Unknown"
  }
            </div>
        </div>
    `;

  return card;
}

function startStomachPumpProcedure(patient) {
  if (!patient) return;

  currentPumpPatient = patient;
  pumpAnalysisInProgress = true;

  const backToOverdosedSelection = document.getElementById(
    "backToOverdosedSelection"
  );
  if (backToOverdosedSelection) {
    backToOverdosedSelection.style.display = "none";
  }

  const stomachPumpSelectionPanel = document.getElementById(
    "stomachPumpSelectionPanel"
  );
  const stomachPumpProcessPanel = document.getElementById(
    "stomachPumpProcessPanel"
  );
  const stomachPumpResultsPanel = document.getElementById(
    "stomachPumpResultsPanel"
  );

  stomachPumpSelectionPanel.style.display = "none";
  stomachPumpProcessPanel.style.display = "block";
  stomachPumpResultsPanel.style.display = "none";

  const pumpPatientNameElement = document.getElementById("pumpPatientName");
  const pumpPatientDetailsElement =
    document.getElementById("pumpPatientDetails");

  if (pumpPatientNameElement) pumpPatientNameElement.textContent = patient.name;
  if (pumpPatientDetailsElement) {
    pumpPatientDetailsElement.textContent = `${
      patient.severity === "critical" ? "CRITICAL" : "STANDARD"
    } Overdose - Emergency Stomach Pump Required`;
  }

  fetch(`https://envi-addictions/startStomachPump`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      patientId: patient.id,
      patientName: patient.name,
      severity: patient.severity,
    }),
  }).catch((error) => {
    console.error("Failed to start stomach pump procedure:", error);
  });

  resetStomachPumpSteps();

  const pumpStatusIcon = document.getElementById("pumpStatusIcon");
  const pumpStatusTitle = document.getElementById("pumpStatusTitle");
  const pumpStatusDescription = document.getElementById(
    "pumpStatusDescription"
  );

  if (pumpStatusIcon) {
    pumpStatusIcon.className = "fas fa-procedures";
    pumpStatusIcon.classList.add("testing");
  }
  if (pumpStatusTitle)
    pumpStatusTitle.textContent = "Initializing Emergency Procedure";
  if (pumpStatusDescription) {
    pumpStatusDescription.textContent =
      "Preparing patient for emergency stomach pump procedure...";
  }

  setTimeout(() => {
    simulateStomachPumpProcedure();
  }, 1000);
}

function resetStomachPumpSteps() {
  for (let i = 1; i <= 4; i++) {
    const step = document.getElementById(`pumpStep${i}`);
    const fill = document.getElementById(`pumpStep${i}Fill`);
    if (step && fill) {
      step.className = "progress-step";
      fill.style.width = "0%";
    }
  }
}

function simulateStomachPumpProcedure() {
  const steps = [
    {
      id: 1,
      duration: 5000,
      icon: "fas fa-procedures",
      title: "Patient Preparation",
      description:
        "Positioning patient and preparing emergency equipment for stomach pump...",
    },
    {
      id: 2,
      duration: 8000,
      icon: "fas fa-syringe",
      title: "Tube Insertion",
      description: "Carefully inserting nasogastric tube for stomach access...",
    },
    {
      id: 3,
      duration: 12000,
      icon: "fas fa-tint",
      title: "Gastric Lavage",
      description: "Flushing stomach contents to remove toxic substances...",
    },
    {
      id: 4,
      duration: 6000,
      icon: "fas fa-heartbeat",
      title: "Recovery Monitoring",
      description:
        "Monitoring patient vitals and ensuring complete recovery...",
    },
  ];

  let currentStepIndex = 0;

  function runPumpStep(stepIndex) {
    if (stepIndex >= steps.length) {
      completeStomachPumpProcedure();
      return;
    }

    const step = steps[stepIndex];
    const stepElement = document.getElementById(`pumpStep${step.id}`);
    const fillElement = document.getElementById(`pumpStep${step.id}Fill`);

    const progressContainer = document.getElementById("pumpProgress");
    if (progressContainer) {
      if (step.id === 1) {
        progressContainer.scrollTop = 0;
      } else if (step.id === 3) {
        progressContainer.scrollTop = progressContainer.scrollHeight;
      }
    }

    const pumpStatusIcon = document.getElementById("pumpStatusIcon");
    const pumpStatusTitle = document.getElementById("pumpStatusTitle");
    const pumpStatusDescription = document.getElementById(
      "pumpStatusDescription"
    );

    if (pumpStatusIcon) {
      pumpStatusIcon.className = step.icon;
      pumpStatusIcon.classList.add("testing");
    }
    if (pumpStatusTitle) pumpStatusTitle.textContent = step.title;
    if (pumpStatusDescription)
      pumpStatusDescription.textContent = step.description;

    if (stepElement) stepElement.className = "progress-step active";

    let progress = 0;
    const interval = setInterval(() => {
      progress += 2;
      if (fillElement) fillElement.style.width = `${progress}%`;

      if (progress >= 100) {
        clearInterval(interval);
        if (stepElement) stepElement.className = "progress-step completed";

        setTimeout(() => {
          runPumpStep(stepIndex + 1);
        }, 500);
      }
    }, step.duration / 50);
  }

  runPumpStep(0);
}

function completeStomachPumpProcedure() {
  const pumpStatusIcon = document.getElementById("pumpStatusIcon");
  const pumpStatusTitle = document.getElementById("pumpStatusTitle");
  const pumpStatusDescription = document.getElementById(
    "pumpStatusDescription"
  );

  if (pumpStatusIcon) {
    pumpStatusIcon.className = "fas fa-check-circle";
    pumpStatusIcon.classList.remove("testing");
    pumpStatusIcon.classList.add("completed");
  }
  if (pumpStatusTitle) pumpStatusTitle.textContent = "Procedure Complete";
  if (pumpStatusDescription) {
    pumpStatusDescription.textContent =
      "Emergency stomach pump procedure completed successfully. Patient is recovering.";
  }

  setTimeout(() => {
    showStomachPumpResults();
  }, 2000);
}

function showStomachPumpResults() {
  if (!currentPumpPatient) return;

  pumpAnalysisInProgress = false;

  const stomachPumpProcessPanel = document.getElementById(
    "stomachPumpProcessPanel"
  );
  const stomachPumpResultsPanel = document.getElementById(
    "stomachPumpResultsPanel"
  );

  stomachPumpProcessPanel.style.display = "none";
  stomachPumpResultsPanel.style.display = "block";

  const resultsPumpPatientName = document.getElementById(
    "resultsPumpPatientName"
  );
  const resultsPumpPatientDetails = document.getElementById(
    "resultsPumpPatientDetails"
  );

  if (resultsPumpPatientName)
    resultsPumpPatientName.textContent = currentPumpPatient.name;
  if (resultsPumpPatientDetails) {
    resultsPumpPatientDetails.textContent = `Emergency Stomach Pump Procedure Completed - Patient is stabilized and recovering`;
  }

  const pumpProcedureStatus = document.getElementById("pumpProcedureStatus");
  const pumpRecoveryTime = document.getElementById("pumpRecoveryTime");

  if (pumpProcedureStatus) {
    pumpProcedureStatus.textContent = "SUCCESS";
    pumpProcedureStatus.className = "summary-value success";
    pumpProcedureStatus.style.color = "#64ff64";
  }

  if (pumpRecoveryTime) {
    const recoveryTime =
      currentPumpPatient.severity === "critical"
        ? "30-60 minutes"
        : "15-30 minutes";
    pumpRecoveryTime.textContent = recoveryTime;
  }
}

function setupStomachPumpEventListeners() {
  const stomachPumpCloseBtn = document.getElementById("stomachPumpCloseBtn");
  const backToOverdosedSelection = document.getElementById(
    "backToOverdosedSelection"
  );
  const backToOverdosedFromResults = document.getElementById(
    "backToOverdosedFromResults"
  );
  const refreshOverdosed = document.getElementById("refreshOverdosed");
  const stomachPumpViewToggleBtn = document.getElementById(
    "stomachPumpViewToggleBtn"
  );

  if (stomachPumpCloseBtn) {
    stomachPumpCloseBtn.removeEventListener("click", closeStomachPumpUI);
    stomachPumpCloseBtn.addEventListener("click", closeStomachPumpUI);
  }

  if (backToOverdosedSelection) {
    backToOverdosedSelection.removeEventListener(
      "click",
      backToOverdosedSelectionHandler
    );
    backToOverdosedSelection.addEventListener(
      "click",
      backToOverdosedSelectionHandler
    );
  }

  if (backToOverdosedFromResults) {
    backToOverdosedFromResults.removeEventListener(
      "click",
      backToOverdosedFromResultsHandler
    );
    backToOverdosedFromResults.addEventListener(
      "click",
      backToOverdosedFromResultsHandler
    );
  }

  if (refreshOverdosed) {
    refreshOverdosed.removeEventListener("click", refreshOverdosedPatients);
    refreshOverdosed.addEventListener("click", refreshOverdosedPatients);
  }

  if (stomachPumpViewToggleBtn) {
    stomachPumpViewToggleBtn.removeEventListener("click", toggleViewMode);
    stomachPumpViewToggleBtn.addEventListener("click", toggleViewMode);
  }
}

function backToOverdosedSelectionHandler() {
  const stomachPumpProcessPanel = document.getElementById(
    "stomachPumpProcessPanel"
  );
  const stomachPumpResultsPanel = document.getElementById(
    "stomachPumpResultsPanel"
  );
  const stomachPumpSelectionPanel = document.getElementById(
    "stomachPumpSelectionPanel"
  );

  stomachPumpProcessPanel.style.display = "none";
  stomachPumpResultsPanel.style.display = "none";
  stomachPumpSelectionPanel.style.display = "flex";

  updateOverdosedPatientsGrid(currentOverdosedPatients);
}

function backToOverdosedFromResultsHandler() {
  const stomachPumpProcessPanel = document.getElementById(
    "stomachPumpProcessPanel"
  );
  const stomachPumpResultsPanel = document.getElementById(
    "stomachPumpResultsPanel"
  );
  const stomachPumpSelectionPanel = document.getElementById(
    "stomachPumpSelectionPanel"
  );

  stomachPumpProcessPanel.style.display = "none";
  stomachPumpResultsPanel.style.display = "none";
  stomachPumpSelectionPanel.style.display = "flex";

  fetch(`https://envi-addictions/refreshOverdosedPatients`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({}),
  });

  updateOverdosedPatientsGrid(currentOverdosedPatients);
}

function refreshOverdosedPatients() {
  fetch(`https://envi-addictions/refreshOverdosedPatients`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({}),
  });
}

let countdownInterval = null;
let countdownEndTime = null;
let countdownTotalTime = null;

function showCountdownTimer(options = {}) {
  const overlay = document.getElementById("countdownOverlay");
  const title = document.getElementById("countdownTitle");
  const subtitle = document.getElementById("countdownSubtitle");
  const status = document.getElementById("countdownStatus");
  const icon = overlay.querySelector(".countdown-icon i");

  title.textContent = options.title || "Rehabilitation Time";
  subtitle.textContent = options.subtitle || "Time remaining in treatment";

  status.className = "countdown-status";
  if (options.type) {
    status.classList.add(options.type);
  }

  if (options.type === "detox") {
    status.innerHTML =
      '<i class="fas fa-flask"></i><span>Detox in Progress</span>';
    icon.className = "fas fa-flask";
    overlay.querySelector(".countdown-icon").style.background =
      "linear-gradient(135deg, #F59E0B, #D97706)";
  } else if (options.type === "involuntary") {
    status.innerHTML =
      '<i class="fas fa-lock"></i><span>Involuntary Treatment</span>';
    icon.className = "fas fa-lock";
    overlay.querySelector(".countdown-icon").style.background =
      "linear-gradient(135deg, #EF4444, #DC2626)";
  } else {
    status.innerHTML =
      '<i class="fas fa-heartbeat"></i><span>Treatment in Progress</span>';
    icon.className = "fas fa-clock";
    overlay.querySelector(".countdown-icon").style.background =
      "linear-gradient(135deg, #3B82F6, #1D4ED8)";
  }

  overlay.style.display = "block";
}

function hideCountdownTimer() {
  const overlay = document.getElementById("countdownOverlay");
  overlay.style.display = "none";

  if (countdownInterval) {
    clearInterval(countdownInterval);
    countdownInterval = null;
  }

  window.countdownClientStartTime = null;
  window.countdownServerStartTime = null;
  countdownEndTime = null;
  countdownTotalTime = null;
  lastDisplayedSeconds = -1;
}

function updateCountdownTimer(endTimeMs, totalTimeMs = null) {
  countdownEndTime = endTimeMs;
  if (totalTimeMs) {
    countdownTotalTime = totalTimeMs;
  }

  window.countdownClientStartTime = null;
  window.countdownServerStartTime = null;
  const overlay = document.getElementById("countdownOverlay");
  if (overlay.style.display === "none") {
    return;
  }
  if (countdownInterval) {
    clearInterval(countdownInterval);
  }
  countdownInterval = setInterval(updateCountdownDisplay, 100);
  updateCountdownDisplay();
}

let lastDisplayedSeconds = -1;

function updateCountdownDisplay() {
  if (!countdownEndTime) {
    return;
  }

  if (!countdownTotalTime) {
    countdownTotalTime = Math.max(0, countdownEndTime - Date.now());
  }

  const startTime = countdownEndTime - countdownTotalTime;
  const now = Date.now();

  if (!window.countdownClientStartTime) {
    window.countdownClientStartTime = now;
    window.countdownServerStartTime = startTime;
  }

  const clientElapsed = now - window.countdownClientStartTime;
  const timeLeft = Math.max(0, countdownTotalTime - clientElapsed);

  const hours = Math.floor(timeLeft / (1000 * 60 * 60));
  const minutes = Math.floor((timeLeft % (1000 * 60 * 60)) / (1000 * 60));
  const seconds = Math.floor((timeLeft % (1000 * 60)) / 1000);

  if (seconds !== lastDisplayedSeconds) {
    lastDisplayedSeconds = seconds;

    const hoursElement = document.getElementById("hoursValue");
    const minutesElement = document.getElementById("minutesValue");
    const secondsElement = document.getElementById("secondsValue");

    secondsElement.style.transform = "scale(1.05)";
    secondsElement.style.transition = "transform 0.1s ease";

    hoursElement.textContent = hours.toString().padStart(2, "0");
    minutesElement.textContent = minutes.toString().padStart(2, "0");
    secondsElement.textContent = seconds.toString().padStart(2, "0");

    setTimeout(() => {
      secondsElement.style.transform = "scale(1)";
    }, 100);
  }

  if (countdownTotalTime) {
    const elapsed = countdownTotalTime - timeLeft;
    const progressPercent = Math.max(
      0,
      Math.min(100, (elapsed / countdownTotalTime) * 100)
    );

    document.getElementById("countdownProgressFill").style.width =
      progressPercent + "%";

    const currentPercentText = Math.floor(progressPercent) + "%";
    const percentElement = document.getElementById("progressPercentage");
    if (percentElement.textContent !== currentPercentText) {
      percentElement.textContent = currentPercentText;
    }
  }

  if (seconds !== lastDisplayedSeconds) {
    const statusElement = document.getElementById("countdownStatus");
    if (statusElement && timeLeft > 0) {
      if (timeLeft < 5 * 60 * 1000) {
        statusElement.innerHTML =
          '<i class="fas fa-clock"></i><span>Almost Complete</span>';
      } else if (timeLeft < 15 * 60 * 1000) {
        statusElement.innerHTML =
          '<i class="fas fa-clock"></i><span>Nearing Completion</span>';
      }
    }
  }

  if (timeLeft <= 0) {
    clearInterval(countdownInterval);
    countdownInterval = null;
    lastDisplayedSeconds = -1;

    const statusElement = document.getElementById("countdownStatus");
    if (statusElement) {
      statusElement.innerHTML =
        '<i class="fas fa-check-circle"></i><span>Complete</span>';
      statusElement.classList.add("complete");
    }
  }
}

function reduceCountdownTime(reductionMs) {
  if (!countdownTotalTime || !window.countdownClientStartTime) {
    console.log(
      "[reduceCountdownTime] Timer not properly initialized, ignoring"
    );
    return;
  }

  const now = Date.now();
  const clientElapsed = now - window.countdownClientStartTime;
  const originalTimeLeft = Math.max(0, countdownTotalTime - clientElapsed);

  window.countdownClientStartTime =
    window.countdownClientStartTime - reductionMs;

  if (countdownEndTime) {
    countdownEndTime = countdownEndTime - reductionMs;
  }

  const newClientElapsed = now - window.countdownClientStartTime;
  const newTimeLeft = Math.max(0, countdownTotalTime - newClientElapsed);
  const actualReduction = originalTimeLeft - newTimeLeft;

  updateCountdownDisplay();
}

let paintingVisible = false;
let paintingCanvas = null;
let paintingCtx = null;
let currentBrushSize = 2;
let currentColor = "#3B82F6";
let isDrawing = false;
let isErasing = false;
let paintedPixels = new Set();
let totalPixels = 0;
let requiredCoverage = 75;
let lastMousePos = { x: 0, y: 0 };
let undoStack = [];
let maxUndoSteps = 20;
let currentToolMode = "brush";
let lineStartPos = null;

function showPaintingUI(options = {}) {
  paintingVisible = true;
  initializeViewMode();

  const paintingContainer = document.getElementById("paintingUI");
  const paintingCoverage = document.getElementById("paintingCoverage");
  const paintingRequiredCoverage = document.getElementById(
    "paintingRequiredCoverage"
  );

  requiredCoverage = options.requiredCoverage || 75;
  paintingRequiredCoverage.textContent = `${requiredCoverage}%`;

  paintingContainer.style.display = "block";
  updateViewMode();

  setTimeout(() => {
    initializePaintingCanvas();
    setupPaintingEventListeners();
  }, 100);
}

function closePaintingUI() {
  if (!paintingVisible) return;

  const canvasArea = paintingCanvas.width * paintingCanvas.height;
  const sampledArea = paintedPixels.size * 1.5;
  const currentCoverage = (sampledArea / canvasArea) * 100;
  const wasCompleted = currentCoverage >= requiredCoverage;

  paintingVisible = false;
  paintedPixels.clear();
  totalPixels = 0;
  undoStack = [];

  document.removeEventListener("mousemove", draw);
  document.removeEventListener("mouseup", stopDrawing);
  document.removeEventListener("keydown", handlePaintingKeyboard);

  const paintingUI = document.getElementById("paintingUI");
  paintingUI.style.display = "none";

  const clearCanvasModal = document.getElementById("clearCanvasModal");
  if (clearCanvasModal) {
    clearCanvasModal.style.display = "none";
  }
  if (wasCompleted) {
    fetch(`https://envi-addictions/paintingCompleted`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        coverage: Math.round(currentCoverage),
        requiredCoverage: requiredCoverage,
        timeSpent: Date.now() - (window.paintingStartTime || Date.now()),
      }),
    });
  } else {
    fetch(`https://envi-addictions/paintingExited`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        coverage: Math.round(currentCoverage),
        requiredCoverage: requiredCoverage,
        timeSpent: Date.now() - (window.paintingStartTime || Date.now()),
      }),
    });
  }
}

function initializePaintingCanvas() {
  paintingCanvas = document.getElementById("paintingCanvas");
  if (!paintingCanvas) {
    console.error("Painting canvas not found");
    return;
  }

  paintingCtx = paintingCanvas.getContext("2d");

  const rect = paintingCanvas.getBoundingClientRect();
  paintingCanvas.width = 600;
  paintingCanvas.height = 600;

  paintingCtx.fillStyle = "#ffffff";
  paintingCtx.fillRect(0, 0, paintingCanvas.width, paintingCanvas.height);

  totalPixels = paintingCanvas.width * paintingCanvas.height;

  paintingCtx.lineCap = "round";
  paintingCtx.lineJoin = "round";

  saveCanvasState();

  updatePaintingProgress();
}

function setupPaintingEventListeners() {
  const paintingCloseBtn = document.getElementById("paintingCloseBtn");
  const paintingViewToggleBtn = document.getElementById(
    "paintingViewToggleBtn"
  );
  const completePaintingBtn = document.getElementById("completePaintingBtn");
  const clearCanvas = document.getElementById("clearCanvas");
  const eraserTool = document.getElementById("eraserTool");
  const undoBtn = document.getElementById("undoBtn");
  const colorWheelPicker = document.getElementById("colorWheelPicker");

  if (paintingCloseBtn) {
    paintingCloseBtn.removeEventListener("click", closePaintingUI);
    paintingCloseBtn.addEventListener("click", closePaintingUI);
  }

  if (completePaintingBtn) {
    completePaintingBtn.removeEventListener("click", completePaintingSession);
    completePaintingBtn.addEventListener("click", completePaintingSession);
  }

  if (clearCanvas) {
    clearCanvas.removeEventListener("click", showClearCanvasConfirmation);
    clearCanvas.addEventListener("click", showClearCanvasConfirmation);
  }

  if (undoBtn) {
    undoBtn.removeEventListener("click", undoLastAction);
    undoBtn.addEventListener("click", undoLastAction);
  }

  if (eraserTool) {
    eraserTool.removeEventListener("click", toggleEraser);
    eraserTool.addEventListener("click", toggleEraser);
  }

  if (colorWheelPicker) {
    colorWheelPicker.removeEventListener("change", selectCustomColor);
    colorWheelPicker.addEventListener("change", selectCustomColor);
  }

  document.querySelectorAll(".brush-btn").forEach((btn) => {
    btn.removeEventListener("click", selectBrushSize);
    btn.addEventListener("click", selectBrushSize);
  });

  document.querySelectorAll(".color-btn").forEach((btn) => {
    btn.removeEventListener("click", selectColor);
    btn.addEventListener("click", selectColor);
  });

  document.querySelectorAll(".tool-mode-btn").forEach((btn) => {
    btn.removeEventListener("click", selectToolMode);
    btn.addEventListener("click", selectToolMode);
  });
  if (paintingCanvas) {
    paintingCanvas.removeEventListener("mousedown", startDrawing);
    paintingCanvas.addEventListener("mousedown", startDrawing);
  }

  document.removeEventListener("mousemove", draw);
  document.removeEventListener("mouseup", stopDrawing);
  document.addEventListener("mousemove", draw);
  document.addEventListener("mouseup", stopDrawing);

  document.removeEventListener("keydown", handlePaintingKeyboard);
  document.addEventListener("keydown", handlePaintingKeyboard);
  setupClearCanvasModal();
}

function selectBrushSize(event) {
  const size = parseInt(event.currentTarget.dataset.size);
  currentBrushSize = size;

  document
    .querySelectorAll(".brush-btn")
    .forEach((btn) => btn.classList.remove("active"));
  event.currentTarget.classList.add("active");
}

function selectColor(event) {
  const color = event.currentTarget.dataset.color;
  currentColor = color;
  isErasing = false;

  document
    .querySelectorAll(".color-btn")
    .forEach((btn) => btn.classList.remove("active"));
  event.currentTarget.classList.add("active");

  document.getElementById("eraserTool")?.classList.remove("active");

  const colorWheelPicker = document.getElementById("colorWheelPicker");
  if (colorWheelPicker) {
    colorWheelPicker.value = color;
  }
}

function selectCustomColor(event) {
  const color = event.target.value;
  currentColor = color;
  isErasing = false;

  document
    .querySelectorAll(".color-btn")
    .forEach((btn) => btn.classList.remove("active"));

  document.getElementById("eraserTool")?.classList.remove("active");
}

function selectToolMode(event) {
  const mode = event.currentTarget.dataset.mode;
  currentToolMode = mode;

  document
    .querySelectorAll(".tool-mode-btn")
    .forEach((btn) => btn.classList.remove("active"));
  event.currentTarget.classList.add("active");

  isDrawing = false;
  lineStartPos = null;

  updateCanvasCursor();
}

function updateCanvasCursor() {
  if (!paintingCanvas) return;

  switch (currentToolMode) {
    case "brush":
      paintingCanvas.style.cursor = "crosshair";
      break;
    case "spray":
      paintingCanvas.style.cursor = "crosshair";
      break;
    case "line":
      paintingCanvas.style.cursor = "crosshair";
      break;
    default:
      paintingCanvas.style.cursor = "crosshair";
  }
}

function toggleEraser() {
  isErasing = !isErasing;
  const eraserBtn = document.getElementById("eraserTool");

  if (isErasing) {
    eraserBtn.classList.add("active");
    document
      .querySelectorAll(".color-btn")
      .forEach((btn) => btn.classList.remove("active"));
  } else {
    eraserBtn.classList.remove("active");
  }
}

function clearPaintingCanvas() {
  if (!paintingCtx) return;

  paintingCtx.fillStyle = "#ffffff";
  paintingCtx.fillRect(0, 0, paintingCanvas.width, paintingCanvas.height);

  paintedPixels.clear();

  saveCanvasState();

  updatePaintingProgress();
}

function startDrawing(event) {
  isDrawing = true;
  const pos = getCanvasPosition(event);
  lastMousePos = pos;

  if (currentToolMode === "line") {
    lineStartPos = pos;
  } else {
    drawPoint(pos.x, pos.y);
  }
}

function draw(event) {
  if (!isDrawing || !paintingCtx) return;

  const pos = getCanvasPosition(event);

  if (pos) {
    if (currentToolMode === "line") {
      lastMousePos = pos;
      return;
    } else if (currentToolMode === "spray") {
      drawSpray(pos.x, pos.y);
    } else {
      drawLine(lastMousePos.x, lastMousePos.y, pos.x, pos.y);
    }
    lastMousePos = pos;
  }
}

function stopDrawing() {
  if (isDrawing) {
    if (currentToolMode === "line" && lineStartPos && lastMousePos) {
      drawStraightLine(
        lineStartPos.x,
        lineStartPos.y,
        lastMousePos.x,
        lastMousePos.y
      );
      lineStartPos = null;
    }

    isDrawing = false;
    saveCanvasState();
  }
}

function getCanvasPosition(event) {
  if (!paintingCanvas) return null;

  const rect = paintingCanvas.getBoundingClientRect();
  const scaleX = paintingCanvas.width / rect.width;
  const scaleY = paintingCanvas.height / rect.height;

  const x = (event.clientX - rect.left) * scaleX;
  const y = (event.clientY - rect.top) * scaleY;

  return {
    x: Math.max(0, Math.min(paintingCanvas.width, x)),
    y: Math.max(0, Math.min(paintingCanvas.height, y)),
  };
}

function drawPoint(x, y) {
  if (!paintingCtx) return;

  paintingCtx.globalCompositeOperation = isErasing
    ? "destination-out"
    : "source-over";
  paintingCtx.fillStyle = isErasing ? "rgba(0,0,0,1)" : currentColor;

  paintingCtx.beginPath();
  paintingCtx.arc(x, y, currentBrushSize / 2, 0, Math.PI * 2);
  paintingCtx.fill();

  trackPaintedArea(x, y, currentBrushSize);
  updatePaintingProgress();
}

function drawLine(x1, y1, x2, y2) {
  if (!paintingCtx) return;

  paintingCtx.globalCompositeOperation = isErasing
    ? "destination-out"
    : "source-over";
  paintingCtx.strokeStyle = isErasing ? "rgba(0,0,0,1)" : currentColor;
  paintingCtx.lineWidth = currentBrushSize;

  paintingCtx.beginPath();
  paintingCtx.moveTo(x1, y1);
  paintingCtx.lineTo(x2, y2);
  paintingCtx.stroke();

  const distance = Math.sqrt((x2 - x1) ** 2 + (y2 - y1) ** 2);
  const steps = Math.max(1, Math.floor(distance));

  for (let i = 0; i <= steps; i++) {
    const t = i / steps;
    const x = x1 + (x2 - x1) * t;
    const y = y1 + (y2 - y1) * t;
    trackPaintedArea(x, y, currentBrushSize);
  }

  updatePaintingProgress();
}

function drawStraightLine(x1, y1, x2, y2) {
  if (!paintingCtx) return;

  paintingCtx.globalCompositeOperation = isErasing
    ? "destination-out"
    : "source-over";
  paintingCtx.strokeStyle = isErasing ? "rgba(0,0,0,1)" : currentColor;
  paintingCtx.lineWidth = currentBrushSize;

  paintingCtx.beginPath();
  paintingCtx.moveTo(x1, y1);
  paintingCtx.lineTo(x2, y2);
  paintingCtx.stroke();

  const distance = Math.sqrt((x2 - x1) ** 2 + (y2 - y1) ** 2);
  const steps = Math.max(1, Math.floor(distance / 2));

  for (let i = 0; i <= steps; i++) {
    const t = i / steps;
    const x = x1 + (x2 - x1) * t;
    const y = y1 + (y2 - y1) * t;
    trackPaintedArea(x, y, currentBrushSize);
  }

  updatePaintingProgress();
}

function trackPaintedArea(centerX, centerY, brushSize) {
  const radius = brushSize / 2;
  // Increase effectiveness for larger brush sizes
  let pixelSize;
  if (brushSize >= 8) {
    // Large brush - much more effective
    pixelSize = Math.max(1, brushSize / 6);
  } else if (brushSize >= 4) {
    // Medium brush - more effective
    pixelSize = Math.max(1, brushSize / 4);
  } else {
    // Small brush - original effectiveness
    pixelSize = Math.max(1, Math.min(2, brushSize / 2));
  }

  for (
    let x = Math.max(0, centerX - radius);
    x < Math.min(paintingCanvas.width, centerX + radius);
    x += pixelSize
  ) {
    for (
      let y = Math.max(0, centerY - radius);
      y < Math.min(paintingCanvas.height, centerY + radius);
      y += pixelSize
    ) {
      const distance = Math.sqrt((x - centerX) ** 2 + (y - centerY) ** 2);
      if (distance <= radius) {
        const pixelKey = `${Math.floor(x / pixelSize)},${Math.floor(
          y / pixelSize
        )}`;
        if (isErasing) {
          paintedPixels.delete(pixelKey);
        } else {
          paintedPixels.add(pixelKey);
        }
      }
    }
  }
}

function drawSpray(x, y) {
  if (!paintingCtx) return;

  paintingCtx.globalCompositeOperation = isErasing
    ? "destination-out"
    : "source-over";
  paintingCtx.fillStyle = isErasing ? "rgba(0,0,0,1)" : currentColor;

  const sprayRadius = currentBrushSize * 2;
  const dotCount = Math.floor(currentBrushSize * 3);

  for (let i = 0; i < dotCount; i++) {
    const angle = Math.random() * Math.PI * 2;
    const distance = Math.random() * sprayRadius;
    const dotX = x + Math.cos(angle) * distance;
    const dotY = y + Math.sin(angle) * distance;

    if (
      dotX >= 0 &&
      dotX < paintingCanvas.width &&
      dotY >= 0 &&
      dotY < paintingCanvas.height
    ) {
      paintingCtx.beginPath();
      paintingCtx.arc(dotX, dotY, 1, 0, Math.PI * 2);
      paintingCtx.fill();

      // Use consistent tracking area for spray based on brush size
      let trackingSize;
      if (currentBrushSize >= 8) {
        trackingSize = Math.max(3, currentBrushSize / 2);
      } else if (currentBrushSize >= 4) {
        trackingSize = Math.max(2, currentBrushSize / 2);
      } else {
        trackingSize = Math.max(2, currentBrushSize / 2);
      }
      trackPaintedArea(dotX, dotY, trackingSize);
    }
  }

  updatePaintingProgress();
}

function updatePaintingProgress() {
  const canvasArea = paintingCanvas.width * paintingCanvas.height;
  const sampledArea = paintedPixels.size * 1.5;
  const currentCoverage = Math.min(100, (sampledArea / canvasArea) * 100);
  const coverageElement = document.getElementById("paintingCoverage");
  const progressText = document.getElementById("paintingProgressText");
  const progressRing = document.getElementById("paintingProgressRing");
  const completionStatus = document.getElementById("paintingCompletionStatus");
  const completePaintingBtn = document.getElementById("completePaintingBtn");

  if (coverageElement) {
    coverageElement.textContent = `${Math.round(currentCoverage)}%`;
  }

  if (progressText) {
    progressText.textContent = `${Math.round(currentCoverage)}%`;
  }

  if (progressRing) {
    const circumference = 2 * Math.PI * 26;
    const offset = circumference - (currentCoverage / 100) * circumference;
    progressRing.style.strokeDashoffset = offset;
  }

  const isComplete = currentCoverage >= requiredCoverage;

  if (completionStatus) {
    if (isComplete) {
      completionStatus.innerHTML =
        '<i class="fas fa-check-circle"></i><span>Painting session complete! You may now finish.</span>';
      completionStatus.classList.add("completed");
    } else {
      const remaining = Math.round(requiredCoverage - currentCoverage);
      completionStatus.innerHTML = `<i class="fas fa-clock"></i><span>Continue painting to complete this therapy session (${remaining}% remaining)</span>`;
      completionStatus.classList.remove("completed");
    }
  }

  if (completePaintingBtn) {
    if (isComplete) {
      completePaintingBtn.classList.remove("disabled");
      completePaintingBtn.disabled = false;
    } else {
      completePaintingBtn.classList.add("disabled");
      completePaintingBtn.disabled = true;
    }
  }
}

function completePaintingSession() {
  const canvasArea = paintingCanvas.width * paintingCanvas.height;
  const sampledArea = paintedPixels.size * 1.5;
  const currentCoverage = (sampledArea / canvasArea) * 100;

  if (currentCoverage < requiredCoverage) {
    showNotification(
      "Incomplete Painting",
      `You need ${Math.round(
        requiredCoverage - currentCoverage
      )}% more coverage to complete this session`,
      "warning",
      3000
    );
    return;
  }

  fetch(`https://envi-addictions/paintingCompleted`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      coverage: Math.round(currentCoverage),
      requiredCoverage: requiredCoverage,
      timeSpent: Date.now() - (window.paintingStartTime || Date.now()),
    }),
  })
    .then(() => {
      showNotification(
        "Painting Complete!",
        "You have successfully completed your therapeutic painting session",
        "success",
        4000
      );

      setTimeout(() => {
        paintingVisible = false;
        paintedPixels.clear();
        totalPixels = 0;
        undoStack = [];

        document.removeEventListener("mousemove", draw);
        document.removeEventListener("mouseup", stopDrawing);
        document.removeEventListener("keydown", handlePaintingKeyboard);

        const paintingUI = document.getElementById("paintingUI");
        paintingUI.style.display = "none";

        const clearCanvasModal = document.getElementById("clearCanvasModal");
        if (clearCanvasModal) {
          clearCanvasModal.style.display = "none";
        }
      }, 2000);
    })
    .catch((error) => {
      console.error("Failed to complete painting session:", error);
      showNotification(
        "Error",
        "Failed to complete painting session",
        "error",
        3000
      );
    });
}

function saveCanvasState() {
  if (!paintingCanvas || !paintingCtx) return;

  const imageData = paintingCtx.getImageData(
    0,
    0,
    paintingCanvas.width,
    paintingCanvas.height
  );
  const pixelState = new Set(paintedPixels);

  undoStack.push({
    imageData: imageData,
    paintedPixels: pixelState,
  });

  if (undoStack.length > maxUndoSteps) {
    undoStack.shift();
  }

  updateUndoButton();
}

function undoLastAction() {
  if (undoStack.length <= 1) return;

  undoStack.pop();

  const previousState = undoStack[undoStack.length - 1];
  if (previousState) {
    paintingCtx.putImageData(previousState.imageData, 0, 0);
    paintedPixels = new Set(previousState.paintedPixels);
    updatePaintingProgress();
  }

  updateUndoButton();
}

function updateUndoButton() {
  const undoBtn = document.getElementById("undoBtn");
  if (undoBtn) {
    if (undoStack.length <= 1) {
      undoBtn.style.opacity = "0.5";
      undoBtn.style.pointerEvents = "none";
    } else {
      undoBtn.style.opacity = "1";
      undoBtn.style.pointerEvents = "auto";
    }
  }
}

function showClearCanvasConfirmation() {
  const clearCanvasModal = document.getElementById("clearCanvasModal");
  if (clearCanvasModal) {
    if (isCompactMode) {
      clearCanvasModal.classList.add("compact-modal");
    } else {
      clearCanvasModal.classList.remove("compact-modal");
    }
    clearCanvasModal.style.display = "block";
  }
}

function setupClearCanvasModal() {
  const clearCanvasModal = document.getElementById("clearCanvasModal");
  const clearCanvasModalClose = document.getElementById(
    "clearCanvasModalClose"
  );
  const clearCanvasCancel = document.getElementById("clearCanvasCancel");
  const clearCanvasConfirm = document.getElementById("clearCanvasConfirm");

  if (clearCanvasModalClose) {
    clearCanvasModalClose.removeEventListener("click", hideClearCanvasModal);
    clearCanvasModalClose.addEventListener("click", hideClearCanvasModal);
  }

  if (clearCanvasCancel) {
    clearCanvasCancel.removeEventListener("click", hideClearCanvasModal);
    clearCanvasCancel.addEventListener("click", hideClearCanvasModal);
  }

  if (clearCanvasConfirm) {
    clearCanvasConfirm.removeEventListener("click", confirmClearCanvas);
    clearCanvasConfirm.addEventListener("click", confirmClearCanvas);
  }

  if (clearCanvasModal) {
    clearCanvasModal.removeEventListener("click", handleClearCanvasModalClick);
    clearCanvasModal.addEventListener("click", handleClearCanvasModalClick);
  }
}

function hideClearCanvasModal() {
  const clearCanvasModal = document.getElementById("clearCanvasModal");
  if (clearCanvasModal) {
    clearCanvasModal.style.display = "none";
  }
}

function confirmClearCanvas() {
  clearPaintingCanvas();
  hideClearCanvasModal();
}

function handleClearCanvasModalClick(event) {
  if (event.target === event.currentTarget) {
    hideClearCanvasModal();
  }
}

function handlePaintingKeyboard(event) {
  if (!paintingVisible) return;

  if (event.ctrlKey && event.key === "z") {
    event.preventDefault();
    undoLastAction();
  }

  if (event.key === "Escape") {
    const clearCanvasModal = document.getElementById("clearCanvasModal");
    if (clearCanvasModal && clearCanvasModal.style.display === "block") {
      hideClearCanvasModal();
    }
  }
}

let puzzleVisible = false;
let puzzleBoard = [];
let correctBoard = [];
let selectedTile = null;
let puzzleMoves = 0;
let targetMoves = 25;
let currentPuzzleImage = "";
let puzzleKeyboardHandler = null;
let puzzleImages = [
  "images/jigsaw1.webp",
  "images/jigsaw2.webp",
  "images/jigsaw3.webp",
  "images/jigsaw4.webp",
  "images/jigsaw5.webp",
];

function showPuzzleUI(options = {}) {
  puzzleVisible = true;

  const puzzleContainer = document.getElementById("puzzleUI");
  const puzzleMovesEl = document.getElementById("puzzleMoves");
  const puzzleTargetEl = document.getElementById("puzzleTarget");

  targetMoves = options.targetMoves || 25;
  puzzleTargetEl.textContent = targetMoves;

  puzzleContainer.style.display = "block";

  setTimeout(() => {
    initializePuzzle();
    setupPuzzleEventListeners();
  }, 100);
}

function closePuzzleUI() {
  if (!puzzleVisible) return;

  const isCompleted = isPuzzleCompleted();
  const currentMoves = puzzleMoves;
  const currentTargetMoves = targetMoves;
  const timeSpent = Date.now() - (window.puzzleStartTime || Date.now());

  puzzleVisible = false;
  puzzleBoard = [];
  correctBoard = [];
  selectedTile = null;
  puzzleMoves = 0;

  if (puzzleKeyboardHandler) {
    document.removeEventListener("keydown", puzzleKeyboardHandler);
    puzzleKeyboardHandler = null;
  }

  const puzzleUI = document.getElementById("puzzleUI");
  puzzleUI.style.display = "none";
  if (isCompleted) {
    fetch(`https://envi-addictions/puzzleCompleted`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        moves: currentMoves,
        targetMoves: currentTargetMoves,
        timeSpent: timeSpent,
      }),
    });
  } else {
    fetch(`https://envi-addictions/puzzleExited`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        moves: currentMoves,
        targetMoves: currentTargetMoves,
        timeSpent: timeSpent,
      }),
    });
  }
}

function initializePuzzle() {
  currentPuzzleImage =
    puzzleImages[Math.floor(Math.random() * puzzleImages.length)];

  const referenceImg = document.getElementById("puzzleReferenceImage");
  if (referenceImg) {
    referenceImg.src = currentPuzzleImage;
  }

  correctBoard = Array.from({ length: 16 }, (_, i) => i);
  puzzleBoard = [...correctBoard];
  shuffleBoard();

  puzzleMoves = 0;
  window.puzzleStartTime = Date.now();

  renderPuzzleBoard();
  updatePuzzleStats();
  updatePuzzleStatus();
}

function shuffleBoard() {
  for (let i = puzzleBoard.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [puzzleBoard[i], puzzleBoard[j]] = [puzzleBoard[j], puzzleBoard[i]];
  }

  if (isPuzzleCompleted()) {
    shuffleBoard();
  }
}

function renderPuzzleBoard() {
  const boardElement = document.getElementById("puzzleBoard");
  if (!boardElement) return;

  boardElement.innerHTML = "";

  for (let i = 0; i < 16; i++) {
    const tile = document.createElement("div");
    tile.className = "puzzle-tile";
    tile.dataset.position = i;
    tile.dataset.value = puzzleBoard[i];

    const pieceValue = puzzleBoard[i];
    const correctRow = Math.floor(pieceValue / 4);
    const correctCol = pieceValue % 4;
    const backgroundX = (correctCol * 100) / 3;
    const backgroundY = (correctRow * 100) / 3;

    tile.style.backgroundImage = `url(${currentPuzzleImage})`;
    tile.style.backgroundPosition = `${backgroundX}% ${backgroundY}%`;
    tile.style.backgroundSize = "400%";

    if (puzzleBoard[i] === i) {
      tile.classList.add("correct");
    }

    tile.addEventListener("click", () => selectTile(i));

    boardElement.appendChild(tile);
  }
}

function selectTile(position) {
  const tiles = document.querySelectorAll(".puzzle-tile");

  if (selectedTile === null) {
    selectedTile = position;
    tiles[position].classList.add("selected");
  } else if (selectedTile === position) {
    selectedTile = null;
    tiles[position].classList.remove("selected");
  } else {
    if (areAdjacent(selectedTile, position)) {
      swapTiles(selectedTile, position);
      puzzleMoves++;
      updatePuzzleStats();
    }

    tiles[selectedTile].classList.remove("selected");
    selectedTile = null;
  }
}

function areAdjacent(pos1, pos2) {
  const row1 = Math.floor(pos1 / 4);
  const col1 = pos1 % 4;
  const row2 = Math.floor(pos2 / 4);
  const col2 = pos2 % 4;

  return (
    (Math.abs(row1 - row2) === 1 && col1 === col2) ||
    (Math.abs(col1 - col2) === 1 && row1 === row2)
  );
}

function swapTiles(pos1, pos2) {
  const tiles = document.querySelectorAll(".puzzle-tile");
  tiles[pos1].classList.add("swapping");
  tiles[pos2].classList.add("swapping");

  [puzzleBoard[pos1], puzzleBoard[pos2]] = [
    puzzleBoard[pos2],
    puzzleBoard[pos1],
  ];

  setTimeout(() => {
    renderPuzzleBoard();
    updatePuzzleStatus();

    if (isPuzzleCompleted()) {
      completePuzzle();
    }
  }, 250);
}

function isPuzzleCompleted() {
  return puzzleBoard.every((value, index) => value === index);
}

function updatePuzzleStats() {
  const movesEl = document.getElementById("puzzleMoves");
  if (movesEl) {
    movesEl.textContent = puzzleMoves;
  }
}

function updatePuzzleStatus() {
  const statusEl = document.getElementById("puzzleStatus");
  const completeBtnEl = document.getElementById("completePuzzleBtn");

  if (isPuzzleCompleted()) {
    if (statusEl) {
      statusEl.innerHTML =
        '<i class="fas fa-check-circle"></i><span>Puzzle completed! You may now finish.</span>';
      statusEl.classList.add("completed");
    }

    if (completeBtnEl) {
      completeBtnEl.classList.remove("disabled");
      completeBtnEl.disabled = false;
    }
  } else {
    if (statusEl) {
      statusEl.innerHTML =
        '<i class="fas fa-clock"></i><span>Swap adjacent tiles to solve the puzzle</span>';
      statusEl.classList.remove("completed");
    }

    if (completeBtnEl) {
      completeBtnEl.classList.add("disabled");
      completeBtnEl.disabled = true;
    }
  }
}

function completePuzzle() {
  const boardEl = document.getElementById("puzzleBoard");
  if (boardEl) {
    boardEl.classList.add("puzzle-complete");
  }

  const tiles = document.querySelectorAll(".puzzle-tile");
  tiles.forEach((tile, index) => {
    setTimeout(() => {
      tile.classList.add("final-position");
    }, index * 50);
  });

  showNotification(
    "Puzzle Solved!",
    "Congratulations! You have solved the puzzle.",
    "success",
    3000
  );

  setTimeout(() => {
    if (puzzleVisible && isPuzzleCompleted()) {
      completePuzzleSession();
    }
  }, 2000);
}

function resetPuzzle() {
  puzzleMoves = 0;
  selectedTile = null;
  window.puzzleStartTime = Date.now();

  puzzleBoard = [...correctBoard];
  shuffleBoard();

  renderPuzzleBoard();
  updatePuzzleStats();
  updatePuzzleStatus();
}

function newPuzzle() {
  const currentIndex = puzzleImages.indexOf(currentPuzzleImage);
  let newIndex;
  do {
    newIndex = Math.floor(Math.random() * puzzleImages.length);
  } while (newIndex === currentIndex && puzzleImages.length > 1);

  currentPuzzleImage = puzzleImages[newIndex];

  const referenceImg = document.getElementById("puzzleReferenceImage");
  if (referenceImg) {
    referenceImg.src = currentPuzzleImage;
  }

  resetPuzzle();
}

function completePuzzleSession() {
  if (!isPuzzleCompleted()) {
    showNotification(
      "Puzzle Incomplete",
      "Please complete the puzzle before finishing the session",
      "warning",
      3000
    );
    return;
  }

  const currentMoves = puzzleMoves;
  const currentTargetMoves = targetMoves;
  const timeSpent = Date.now() - (window.puzzleStartTime || Date.now());

  showNotification(
    "Puzzle Complete!",
    "You have successfully completed your therapeutic puzzle session",
    "success",
    3000
  );

  fetch(`https://envi-addictions/puzzleCompleted`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      moves: currentMoves,
      targetMoves: currentTargetMoves,
      timeSpent: timeSpent,
    }),
  })
    .then(() => {
      setTimeout(() => {
        puzzleVisible = false;
        puzzleBoard = [];
        correctBoard = [];
        selectedTile = null;
        puzzleMoves = 0;

        const puzzleUI = document.getElementById("puzzleUI");
        puzzleUI.style.display = "none";
      }, 1500);
    })
    .catch((error) => {
      console.error("Failed to complete puzzle session:", error);
      showNotification(
        "Error",
        "Failed to complete puzzle session",
        "error",
        3000
      );
    });
}

function setupPuzzleEventListeners() {
  const puzzleCloseBtn = document.getElementById("puzzleCloseBtn");
  const completePuzzleBtn = document.getElementById("completePuzzleBtn");
  const shufflePuzzleBtn = document.getElementById("shufflePuzzleBtn");
  const resetPuzzleBtn = document.getElementById("resetPuzzleBtn");

  if (puzzleCloseBtn) {
    puzzleCloseBtn.removeEventListener("click", closePuzzleUI);
    puzzleCloseBtn.addEventListener("click", closePuzzleUI);
  }

  if (completePuzzleBtn) {
    completePuzzleBtn.removeEventListener("click", completePuzzleSession);
    completePuzzleBtn.addEventListener("click", completePuzzleSession);
  }

  if (shufflePuzzleBtn) {
    shufflePuzzleBtn.removeEventListener("click", newPuzzle);
    shufflePuzzleBtn.addEventListener("click", newPuzzle);
  }

  if (resetPuzzleBtn) {
    resetPuzzleBtn.removeEventListener("click", resetPuzzle);
    resetPuzzleBtn.addEventListener("click", resetPuzzle);
  }

  if (puzzleKeyboardHandler) {
    document.removeEventListener("keydown", puzzleKeyboardHandler);
  }

  puzzleKeyboardHandler = function (event) {
    if (event.key === "Escape" && puzzleVisible) {
      closePuzzleUI();
    }
  };

  document.addEventListener("keydown", puzzleKeyboardHandler);
}

let memoryVisible = false;
let memoryCards = [];
let flippedCards = [];
let matchedPairs = 0;
let memoryFlips = 0;
let memoryStartTime = null;
let memoryTimer = null;
let currentDifficulty = "medium";
let currentTheme = "nature";
let isFlipping = false;

const memorySymbols = {
  nature: [
    "🌸",
    "🌺",
    "🌻",
    "🌷",
    "🌹",
    "🌿",
    "🍀",
    "🌳",
    "🦋",
    "🐝",
    "🌙",
    "⭐",
  ],
  positive: [
    "😊",
    "❤️",
    "🌟",
    "✨",
    "🏆",
    "🎉",
    "🙌",
    "👏",
    "💫",
    "🌈",
    "☀️",
    "💖",
  ],
  calming: [
    "💙",
    "💜",
    "🟦",
    "🟪",
    "🔵",
    "🟣",
    "💎",
    "🔷",
    "🔹",
    "🌀",
    "❄️",
    "💧",
  ],
  geometric: [
    "⬛",
    "⬜",
    "🔺",
    "🔻",
    "◆",
    "◇",
    "⬟",
    "⭕",
    "🔲",
    "🔳",
    "▲",
    "▼",
  ],
};

function showMemoryUI(options = {}) {
  memoryVisible = true;
  initializeViewMode();

  const memoryContainer = document.getElementById("memoryUI");
  currentDifficulty = options.difficulty || "medium";
  currentTheme = options.theme || "nature";

  memoryContainer.style.display = "block";
  updateViewMode();

  setTimeout(() => {
    initializeMemoryGame();
    setupMemoryEventListeners();
  }, 100);
}

function closeMemoryUI() {
  if (!memoryVisible) return;

  const isCompleted = matchedPairs === getRequiredPairs();
  const currentFlips = memoryFlips;
  const timeSpent = Date.now() - (window.memoryStartTime || Date.now());

  memoryVisible = false;
  memoryCards = [];
  flippedCards = [];
  matchedPairs = 0;
  memoryFlips = 0;
  memoryStartTime = null;
  isFlipping = false;

  if (memoryTimer) {
    clearInterval(memoryTimer);
    memoryTimer = null;
  }

  const memoryUI = document.getElementById("memoryUI");
  memoryUI.style.display = "none";

  if (isCompleted) {
    fetch(`https://envi-addictions/memoryCompleted`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        flips: currentFlips,
        difficulty: currentDifficulty,
        theme: currentTheme,
        timeSpent: timeSpent,
      }),
    });
  } else {
    fetch(`https://envi-addictions/memoryExited`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        flips: currentFlips,
        difficulty: currentDifficulty,
        theme: currentTheme,
        timeSpent: timeSpent,
      }),
    });
  }
}

function initializeMemoryGame() {
  const difficultySelect = document.getElementById("memoryDifficulty");
  const themeSelect = document.getElementById("memoryTheme");

  if (difficultySelect) {
    difficultySelect.value = currentDifficulty;
  }
  if (themeSelect) {
    themeSelect.value = currentTheme;
  }

  createMemoryBoard();
  resetMemoryStats();
  startMemoryTimer();
  updateMemoryStatus();
}

function createMemoryBoard() {
  const memoryBoard = document.getElementById("memoryBoard");
  if (!memoryBoard) return;

  memoryBoard.innerHTML = "";
  memoryCards = [];
  flippedCards = [];
  matchedPairs = 0;
  memoryBoard.className = `memory-board ${currentDifficulty}`;
  const symbols = memorySymbols[currentTheme] || memorySymbols.nature;
  const pairsNeeded = getRequiredPairs();
  const cardSymbols = [];
  for (let i = 0; i < pairsNeeded; i++) {
    const symbol = symbols[i % symbols.length];
    cardSymbols.push(symbol, symbol);
  }
  shuffleArray(cardSymbols);
  cardSymbols.forEach((symbol, index) => {
    const cardElement = createMemoryCard(symbol, index);
    memoryBoard.appendChild(cardElement);
    memoryCards.push({
      element: cardElement,
      symbol: symbol,
      id: index,
      isFlipped: false,
      isMatched: false,
    });
  });
}

function createMemoryCard(symbol, id) {
  const card = document.createElement("div");
  card.className = `memory-card theme-${currentTheme}`;
  card.dataset.id = id;
  card.addEventListener("click", () => flipCard(id));

  card.innerHTML = `
    <div class="card-face card-back"></div>
    <div class="card-face card-front">
      <div class="card-symbol">${symbol}</div>
    </div>
  `;

  return card;
}

function flipCard(cardId) {
  if (isFlipping || flippedCards.length >= 2) return;

  const card = memoryCards[cardId];
  if (!card || card.isFlipped || card.isMatched) return;
  card.isFlipped = true;
  card.element.classList.add("flipped");
  flippedCards.push(card);
  memoryFlips++;

  updateMemoryStats();

  if (flippedCards.length === 2) {
    isFlipping = true;
    setTimeout(() => {
      checkForMatch();
    }, 600);
  }
}

function checkForMatch() {
  const [card1, card2] = flippedCards;

  if (card1.symbol === card2.symbol) {
    // Match found
    card1.isMatched = true;
    card2.isMatched = true;
    card1.element.classList.add("matched");
    card2.element.classList.add("matched");
    card1.element.classList.add("matching");
    card2.element.classList.add("matching");

    setTimeout(() => {
      const card1Symbol = card1.element.querySelector(".card-symbol");
      const card2Symbol = card2.element.querySelector(".card-symbol");
      if (card1Symbol) card1Symbol.innerHTML = '<i class="fas fa-check"></i>';
      if (card2Symbol) card2Symbol.innerHTML = '<i class="fas fa-check"></i>';
    }, 300);

    matchedPairs++;

    setTimeout(() => {
      card1.element.classList.remove("matching");
      card2.element.classList.remove("matching");
    }, 600);

    if (matchedPairs === getRequiredPairs()) {
      setTimeout(() => {
        completeMemorySession();
      }, 1000);
    }
  } else {
    setTimeout(() => {
      card1.isFlipped = false;
      card2.isFlipped = false;
      card1.element.classList.remove("flipped");
      card2.element.classList.remove("flipped");
    }, 300);
  }

  flippedCards = [];
  isFlipping = false;
  updateMemoryStats();
  updateMemoryStatus();
}

function getRequiredPairs() {
  switch (currentDifficulty) {
    case "easy":
      return 6; // 4x3 = 12 cards, 6 pairs
    case "medium":
      return 8; // 4x4 = 16 cards, 8 pairs
    case "hard":
      return 12; // 6x4 = 24 cards, 12 pairs
    default:
      return 8;
  }
}

function updateMemoryStats() {
  const flipsElement = document.getElementById("memoryFlips");
  const matchesElement = document.getElementById("memoryMatches");
  const accuracyElement = document.getElementById("memoryAccuracy");

  if (flipsElement) flipsElement.textContent = memoryFlips;
  if (matchesElement) matchesElement.textContent = matchedPairs;

  if (accuracyElement) {
    const accuracy =
      memoryFlips > 0
        ? Math.round(((matchedPairs * 2) / memoryFlips) * 100)
        : 0;
    accuracyElement.textContent = `${accuracy}%`;
  }
}

function startMemoryTimer() {
  memoryStartTime = Date.now();
  window.memoryStartTime = memoryStartTime;

  memoryTimer = setInterval(() => {
    const elapsed = Date.now() - memoryStartTime;
    const minutes = Math.floor(elapsed / 60000);
    const seconds = Math.floor((elapsed % 60000) / 1000);

    const timeElement = document.getElementById("memoryTime");
    if (timeElement) {
      timeElement.textContent = `${minutes}:${seconds
        .toString()
        .padStart(2, "0")}`;
    }
  }, 1000);
}

function resetMemoryStats() {
  memoryFlips = 0;
  matchedPairs = 0;
  flippedCards = [];
  updateMemoryStats();
}

function updateMemoryStatus() {
  const statusElement = document.getElementById("memoryStatus");
  const completeButton = document.getElementById("completeMemoryGame");

  const isCompleted = matchedPairs === getRequiredPairs();

  if (statusElement) {
    if (isCompleted) {
      statusElement.innerHTML =
        '<i class="fas fa-check-circle"></i><span>All pairs matched! You may now complete the session.</span>';
      statusElement.classList.add("completed");
    } else {
      const remaining = getRequiredPairs() - matchedPairs;
      statusElement.innerHTML = `<i class="fas fa-clock"></i><span>Find matching pairs - ${remaining} pairs remaining</span>`;
      statusElement.classList.remove("completed");
    }
  }

  if (completeButton) {
    if (isCompleted) {
      completeButton.classList.remove("disabled");
      completeButton.disabled = false;
    } else {
      completeButton.classList.add("disabled");
      completeButton.disabled = true;
    }
  }
}

function completeMemorySession() {
  if (matchedPairs !== getRequiredPairs()) {
    showNotification(
      "Game Incomplete",
      "Please match all pairs to complete the memory training session",
      "warning",
      3000
    );
    return;
  }

  const currentFlips = memoryFlips;
  const timeSpent = Date.now() - (window.memoryStartTime || Date.now());

  showNotification(
    "Memory Training Complete!",
    "You have successfully completed your memory training session",
    "success",
    3000
  );

  fetch(`https://envi-addictions/memoryCompleted`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      flips: currentFlips,
      difficulty: currentDifficulty,
      theme: currentTheme,
      timeSpent: timeSpent,
    }),
  })
    .then(() => {
      setTimeout(() => {
        memoryVisible = false;
        memoryCards = [];
        flippedCards = [];
        matchedPairs = 0;
        memoryFlips = 0;
        memoryStartTime = null;
        isFlipping = false;

        if (memoryTimer) {
          clearInterval(memoryTimer);
          memoryTimer = null;
        }

        const memoryUI = document.getElementById("memoryUI");
        memoryUI.style.display = "none";
      }, 1500);
    })
    .catch((error) => {
      console.error("Failed to complete memory session:", error);
      showNotification(
        "Error",
        "Failed to complete memory training session",
        "error",
        3000
      );
    });
}

function newMemoryGame() {
  const difficultySelect = document.getElementById("memoryDifficulty");
  const themeSelect = document.getElementById("memoryTheme");

  if (difficultySelect) {
    currentDifficulty = difficultySelect.value;
  }
  if (themeSelect) {
    currentTheme = themeSelect.value;
  }

  createMemoryBoard();
  resetMemoryStats();
  startMemoryTimer();
  updateMemoryStatus();
}

function resetMemoryGame() {
  createMemoryBoard();
  resetMemoryStats();
  startMemoryTimer();
  updateMemoryStatus();
}

function setupMemoryEventListeners() {
  const memoryCloseBtn = document.getElementById("memoryCloseBtn");

  const completeMemoryGame = document.getElementById("completeMemoryGame");
  const newMemoryGameBtn = document.getElementById("newMemoryGame");
  const resetMemoryGameBtn = document.getElementById("resetMemoryGame");
  const difficultySelect = document.getElementById("memoryDifficulty");
  const themeSelect = document.getElementById("memoryTheme");

  if (memoryCloseBtn) {
    memoryCloseBtn.removeEventListener("click", closeMemoryUI);
    memoryCloseBtn.addEventListener("click", closeMemoryUI);
  }

  if (completeMemoryGame) {
    completeMemoryGame.removeEventListener("click", completeMemorySession);
    completeMemoryGame.addEventListener("click", completeMemorySession);
  }

  if (newMemoryGameBtn) {
    newMemoryGameBtn.removeEventListener("click", newMemoryGame);
    newMemoryGameBtn.addEventListener("click", newMemoryGame);
  }

  if (resetMemoryGameBtn) {
    resetMemoryGameBtn.removeEventListener("click", resetMemoryGame);
    resetMemoryGameBtn.addEventListener("click", resetMemoryGame);
  }

  if (difficultySelect) {
    difficultySelect.removeEventListener("change", newMemoryGame);
    difficultySelect.addEventListener("change", newMemoryGame);
  }

  if (themeSelect) {
    themeSelect.removeEventListener("change", newMemoryGame);
    themeSelect.addEventListener("change", newMemoryGame);
  }
}

function shuffleArray(array) {
  for (let i = array.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [array[i], array[j]] = [array[j], array[i]];
  }
  return array;
}
