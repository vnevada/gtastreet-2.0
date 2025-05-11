import { useState, useEffect, createContext } from "react";

const getConfig = await fetchData().then(data => { return data });
async function fetchData() { try { const response = await fetch('../../../public/Config.json', { headers: { 'Content-Type': 'application/json', 'Accept': 'application/json' } }); const data = await response.json(); return data; } catch (error) { console.error('Error receiving data. Make sure the json files in the public file. [Config.json]', error); throw error; } }
await new Promise(resolve => setTimeout(resolve, 250));

const Context = createContext();
const ContextProvider = ({ children }) => {
    const Config = getConfig;
    const [useMetaData, setUseMetaData] = useState(false);
    const [activeCategory, setActiveCategory] = useState("analyses");
    const [categorys, setCategorys] = useState({
        [1]: {
            ["name"]: Config.languages.category_analyses,
            ["cname"]: "analyses",
            ["icon"]: "search",
        },
        [2]: {
            ["name"]: Config.languages.category_proccessing,
            ["cname"]: "proccessing",
            ["icon"]: "settings",
        },
        [3]: {
            ["name"]: Config.languages.category_archive,
            ["cname"]: "archive",
            ["icon"]: "archive",
        },
    });
    
    const [player, setPlayer] = useState({
        name: "Ayazwai Richardson",
        grade: "Detective",
    })
    
    const [archive, setArchive] = useState({});
    const [analyses, setAnalyses] = useState({});
    const [processingAnalyses, setProcessingAnalyses] = useState({});

    const [selectedAnalysesDetails, setSelectedAnalysesDetails] = useState(null);
    const [beginAnalysesID, setBeginAnalysesID] = useState(null);
    const [editeEvidenceID, setEditeEvidenceID] = useState(null);

    const updateAnalyses = (newAnalyses) => {
        setAnalyses({ ...newAnalyses });
    };

    const updateArchive = (newArchive) => {
        setArchive({ ...newArchive });
    }

    const addNewArchiveItem = (id, data) => {
        setArchive((prev) => {
            return {
                ...prev,
                [id]: data
            }
        });
    }

    const deleteArchiveItem = (id) => {
        setArchive((prev) => {
            const newArchive = { ...prev };
            delete newArchive[id];
            return newArchive;
        })
    }

    const changeToDefault = () => {
        setBeginAnalysesID(null);
        setEditeEvidenceID(null);
        setSelectedAnalysesDetails(null);
    }

    const exitTheJob = () => {
        changeToDefault();
        setArchive({});
        setAnalyses({});
        setProcessingAnalyses({});
        setActiveCategory("analyses");
    }

    useEffect(() => {
        changeToDefault();
    }, [activeCategory])

    return (
        <Context.Provider value={{ 
            Config,
            useMetaData, setUseMetaData,

            activeCategory, setActiveCategory, categorys, setCategorys,
            player, setPlayer,

            archive, updateArchive, addNewArchiveItem, deleteArchiveItem,
            analyses, updateAnalyses,
            processingAnalyses, setProcessingAnalyses,

            beginAnalysesID, setBeginAnalysesID,
            selectedAnalysesDetails, setSelectedAnalysesDetails,
            editeEvidenceID, setEditeEvidenceID,


            changeToDefault, exitTheJob
        }}>
            {children}
        </Context.Provider>
    )
}

export { ContextProvider, Context }