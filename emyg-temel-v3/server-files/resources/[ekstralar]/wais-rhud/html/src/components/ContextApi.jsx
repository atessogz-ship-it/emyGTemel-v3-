import { useState, useEffect, createContext } from "react";

const getConfig = await fetchData().then(data => { return data });
async function fetchData() { try { const response = await fetch('../../../public/Config.json', { headers: { 'Content-Type': 'application/json', 'Accept': 'application/json' } }); const data = await response.json(); return data; } catch (error) { console.error('Error receiving data. Make sure the json files in the public file. [Config.json]', error); throw error; } }
await new Promise(resolve => setTimeout(resolve, 250));

const Context = createContext();
const ContextProvider = ({ children }) => {
    const Config = getConfig
    const [Colors, setColors] = useState({ 
        hunger: localStorage.getItem('wais-rhud-hunger') || Config.colors.hunger, 
        thirst: localStorage.getItem('wais-rhud-thirst') || Config.colors.thirst, 
        stress: localStorage.getItem('wais-rhud-stress') || Config.colors.stress, 
        stamina: localStorage.getItem('wais-rhud-stamina') || Config.colors.stamina, 
        mic: localStorage.getItem('wais-rhud-mic') || Config.colors.mic
    })
    const [carHudType, setCarHudType] = useState(localStorage.getItem('wais-rhud-carhud') || Config.carhud)
    const [settingsMenu, setSettingsMenu] = useState(false)
    const [showmapOnlyIncar, setShowmapOnlyIncar] = useState(false)
    const [clockType, setClockType] = useState("24")
    const [dateFormat, setDateFormat] = useState("dd/mm/yyyy")
    const [useStress, setUseStress] = useState(false)
    const [cinematic, setCinematic] = useState(false)
    const [playerID, setPlayerID] = useState(0)
    const [jumped, setJumped] = useState(false)
    const [incar, setIncar] = useState(false)
    const [speedtype, setSpeedtype] = useState("kmh")
    const [showmoney, setShowmoney] = useState(false)

    const changeColor = (type, color) => {
        setColors({ ...Colors, [type]: color })
        localStorage.setItem(`wais-rhud-${type}`, color)
    }

    const changeCarHudType = (type) => {
        setCarHudType(type)
        localStorage.setItem('wais-rhud-carhud', type)
    }

    const resetAll = () => {
        setCarHudType(Config.carhud)
        setColors({ 
            hunger: Config.colors.hunger, 
            thirst: Config.colors.thirst, 
            stress: Config.colors.stress, 
            stamina: Config.colors.stamina, 
            mic: Config.colors.mic
        })
        localStorage.setItem('wais-rhud-carhud', Config.carhud)
        localStorage.setItem('wais-rhud-hunger', Config.colors.hunger)
        localStorage.setItem('wais-rhud-thirst', Config.colors.thirst)
        localStorage.setItem('wais-rhud-stress', Config.colors.stress)
        localStorage.setItem('wais-rhud-stamina', Config.colors.stamina)
        localStorage.setItem('wais-rhud-mic', Config.colors.mic)
    }

    return (
        <Context.Provider value={{ 
            Config, resetAll,
            Colors, changeColor,
            settingsMenu, setSettingsMenu,
            carHudType, changeCarHudType,
            playerID, setPlayerID,
            cinematic, setCinematic,
            useStress, setUseStress,
            jumped, setJumped,
            incar, setIncar,
            clockType, setClockType,
            showmapOnlyIncar, setShowmapOnlyIncar,
            speedtype, setSpeedtype,
            dateFormat, setDateFormat,
            showmoney, setShowmoney
        }}>
            {children}
        </Context.Provider>
    )
}

export { ContextProvider, Context }