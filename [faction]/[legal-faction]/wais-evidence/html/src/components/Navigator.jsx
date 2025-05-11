import { useEffect, useContext } from 'react';
import { Context } from './Context';
import Emit from './Emit';

import { FaSearchengin, FaSignOutAlt  } from "react-icons/fa";
import { IoSettings } from "react-icons/io5";
import { TbArchiveFilled } from "react-icons/tb";

const Navigator = () => {
    const { Config, activeCategory, setActiveCategory, categorys } = useContext(Context);
    const Icons = {
        ["search"]: [<FaSearchengin id='icon' key={"icon_x"} />],
        ["settings"]: [<IoSettings id='icon' key={"icon_z"} />],
        ["archive"]: [<TbArchiveFilled id='icon' key={"icon_y"} />],
        ["signout"]: [<FaSignOutAlt id='icon' key={"icon_b"} />],
    }

    return (
        <div className="navigator">
            <div className="navigator-top">
                {
                    Object.keys(categorys).map((key) => {
                        const category = categorys[key];
                        return (
                            <div className={`nav-item ${activeCategory == category.cname ? "active" : ""}`}
                                onClick={(e) => setActiveCategory(category.cname)}
                                key={category.name + key}
                            >
                                <div className="nav-item-shadow"></div>
                                <div className="nav-item-image">
                                    <img src={`../public/images/nav_bg${key}.png`} />
                                </div>
                                <div className="nav-item-icon">
                                    {Icons[category.icon]}
                                </div>
                                <span>{category.name}</span>
                            </div>
                        )
                    })
                }
            </div>
            <div className="nav-item exit"
                onClick={(e) => {
                    Emit('closeUI', {}, (closed) => {
                        setActiveCategory("analyses");
                    });
                }}
            >
                <div className="nav-item-shadow"></div>
                <div className="nav-item-image">
                    <img src="../public/images/nav_bg3.png" />
                </div>
                <div className="nav-item-icon">
                    {Icons["signout"]}
                </div>
                <span>{Config.languages.category_exit}</span>
            </div>
        </div>
    )
}

export default Navigator;