import { useState, useContext, useMemo } from "react";
import { Context } from "./Context";
import Navigator from './Navigator';
import Header from './Elements/Header';
import ArchiveBox from './Elements/Archivebox';

import { FaSearch } from "react-icons/fa";

const Archive = () => {
    const { Config, player, archive } = useContext(Context);
    const Lang = Config.languages;
    const [filterValue, setFilterValue] = useState(null);

    const buildArchive = useMemo(() => {
        const sortedArchive = Object.keys(archive).filter((id) => {
            const data = archive[id];
            const searchString = (filterValue || '').toLowerCase();
            return (
                data.creator.toLowerCase().includes(searchString) ||
                id.toLowerCase().includes(searchString)
            );
        }).sort((a, b) => {
            const dateA = new Date(archive[a].date);
            const dateB = new Date(archive[b].date);
            return dateA - dateB;
        });

        return sortedArchive.map((id) => {
            const data = archive[id];
            return (
                <ArchiveBox key={id} id={id} creator={data.creator} status="Solved" type={data.type} />
            );
        });
    }, [archive, filterValue]);

    return (
        <>
            <Header />
            <div className="wrapper">
                <div className="left-wrapper"
                    style={{
                        padding: ".5vh"
                    }}
                >
                    <div className="search-archive">
                        <div className="search-icon">
                            <FaSearch id="icon" />
                        </div>
                        <input type="text" placeholder={Lang.search_placeholder} 
                            onChange={(e) => setFilterValue(e.target.value)}
                        />
                    </div>
                    <div className="evidence-list full">
                        {/* <ArchiveBox id={1} creator="John Doe" status="Solved" type={"bullet"} /> */}
                        {buildArchive}
                    </div>
                </div>
                <Navigator />
            </div>
        </>
    )
}

export default Archive;