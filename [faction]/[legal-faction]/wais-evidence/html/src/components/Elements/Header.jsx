import { useContext } from "react";
import { Context } from "../Context";

const Header = () => {
    const { Config } = useContext(Context);

    return (
        <>
        <div className="header">    
            <div className="header-left">
                <span>{Config.languages.title}</span>
                <span>{Config.languages.subtitle}</span>
            </div>
            <div className="header-right">
                <span>{Config.languages.description}</span>
            </div>
        </div>
        <div className="divider">
            <div className="divider-active"></div>
            <div className="divider-deactive"></div>
        </div>
        </>
    )
}

export default Header;