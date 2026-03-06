import { Context } from "./ContextApi";
import { useContext } from "react";
import Emit from "./Emit";

import { IoIosClose } from "react-icons/io";
import { BsFillDropletFill } from "react-icons/bs";
import { FaMicrophone, FaHamburger, FaBrain, FaRunning } from "react-icons/fa";

const SettingsMenu = () => {
    const { Config, Colors, changeColor, carHudType, changeCarHudType, setSettingsMenu, resetAll } = useContext(Context)

    return (
        <div className="settings-popup">
            <div className="settings-menu">
                <div className="menu-header">
                    <div className="menu-image">
                        <img src='../public/images/menu-icon.png' />
                    </div>
                    <div className="menu-titles">
                        <span>{Config.language.title}</span>
                        <span>{Config.language.title2}</span>
                    </div>
                    <div className="menu-text">
                        <span>{Config.language.header}</span>
                    </div>
                    <div className="close-button" onClick={(e => Emit('closeSettings', {}, () => {}))}>
                        <IoIosClose className='button-icon' />
                    </div>
                </div>
                <div className="option direction">
                    <span>{Config.language.bar_color}</span>
                    <div className="color-bars">
                        <div className="color-bar">
                            <input type="color" value={Colors.mic} onChange={(e) => changeColor('mic', e.target.value)} />
                            <FaMicrophone id="icon" color={Colors.mic} />
                        </div>
                        <div className="color-bar">
                            <input type="color" value={Colors.hunger} onChange={(e) => changeColor('hunger', e.target.value)} />
                            <FaHamburger id="icon" color={Colors.hunger} />
                        </div>
                        <div className="color-bar">
                            <input type="color" value={Colors.thirst} onChange={(e) => changeColor('thirst', e.target.value)} />
                            <BsFillDropletFill id="icon" color={Colors.thirst} />
                        </div>
                        <div className="color-bar">
                            <input type="color" value={Colors.stress} onChange={(e) => changeColor('stress', e.target.value)} />
                            <FaBrain id="icon" color={Colors.stress} />
                        </div>
                        <div className="color-bar">
                            <input type="color" value={Colors.stamina} onChange={(e) => changeColor('stamina', e.target.value)} />
                            <FaRunning id="icon" color={Colors.stamina} />
                        </div>
                    </div>
                </div>
                <div className="option">
                    <span>{Config.language.speedometer_type}</span>
                    <div className="selection">
                        <div className={`selection-option ${carHudType == "easy" ? "active" : ""}`}
                            onClick={(e) => changeCarHudType("easy")}
                        >
                            <span>{Config.language.easy}</span>
                        </div>
                        <div className={`selection-option ${carHudType == "new" ? "active" : ""}`} 
                            onClick={(e) => changeCarHudType("new")}
                        >
                            <span>{Config.language.new}</span>
                        </div>
                    </div>
                </div>
                <div className="option" id="reset" 
                    style={{
                        justifyContent: 'center'
                    }}
                    onClick={(e) => resetAll()}
                >
                    <span style={{width: "unset", fontWeight: "700", color: "#fff", fontSize: "1.5vh"}} >{Config.language.reset}</span>
                </div>
            </div>
        </div>
    )
}

export default SettingsMenu;