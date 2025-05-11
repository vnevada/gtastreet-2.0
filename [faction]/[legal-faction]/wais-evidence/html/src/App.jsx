import { useState, useEffect, useContext } from 'react';
import { Context } from './components/Context';
import Background from './components/Elements/Background';
import Analyses from './components/Analyses';
import Proccessing from './components/Proccessing';
import Archive from './components/Archive';
import Modal from './components/Elements/Modal';
import BulletDetails from './components/Elements/BulletDetails';
import DnaDetails from './components/Elements/DnaDetails';
import Emit from './components/Emit';

import '../public/css/app.css';
const App = () => {
  const { activeCategory, editeEvidenceID, selectedAnalysesDetails } = useContext(Context);
  const [showUI, setShowUI] = useState(false);

  return (
    <div className="container" data-hide={!showUI}>
      <Background />
      {editeEvidenceID != null && <Modal />}
      <div className="right-container">
        {
          selectedAnalysesDetails == null ? (
            activeCategory === "analyses" ? (
              <Analyses />
            ) : activeCategory === "proccessing" ? (
              <Proccessing />
            ) : activeCategory === "archive" ? (
              <Archive />
            ) : null
          ) : selectedAnalysesDetails.type === "bullet" ? (
            <BulletDetails />
          ) : selectedAnalysesDetails.type === "dna" ? (
            <DnaDetails />
          ) : null
        }
      </div>
    </div>
  )
}

export default App;