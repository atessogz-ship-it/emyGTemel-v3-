import { useState, useContext, useEffect } from 'react'
import { Context } from './components/ContextApi'

import '../public/css/style.css'
import ServerInfos from './components/ServerInfos';
import SettingsMenu from './components/SettingsMenu';
import Carhud_Easy from './components/Carhud_Easy';
import Carhud_New from './components/Carhud_New';
import StatusHud from './components/StatusHud';
import Emit from './components/Emit';

const App = () => {
  const {incar, setIncar, carHudType, settingsMenu, setPlayerID, setJumped, setClockType, setUseStress, setShowmapOnlyIncar, cinematic, setSettingsMenu, setSpeedtype, setCinematic, setDateFormat, setShowmoney } = useContext(Context)
  const [showUI, setShowUI] = useState(true)

  const [status, setStatus] = useState({
    health: 0,
    armour: 0,
    hunger: 0,
    thirst: 0,
    stress: 0,
    stamina: 0,
    inwater: false,
  })
  
  const [talkState, setTalkState] = useState({
    radio: false,
    talking: false,
    distance: 0,
  })

  const [carStatus, setCarStatus] = useState({
    speed: 40,
    fuel: 0,
    gear: 0,
    rpm: 0,
    maxgear: 0,

    belt: false,
    door: false,
    light: false,
    engine: false,
    handbrake: false,
  })

  const [moneyStates, setMoneyStates] = useState({
    bank: 0,
    cash: 0,
  });

  const [playerJob, setPlayerJob] = useState("Unemployed")

  useEffect(() => {
    const mHandler = e => {
      const type = e.data.type
      switch(type) {
        case "PLAYER_LOADED":
          setShowUI(true)
          setPlayerID(e.data.playerId)
          break;
        case "DEFAULT_VERIABLES":
          setClockType(e.data.clock)
          setUseStress(e.data.useStress)
          setShowmapOnlyIncar(!e.data.showOnlyInCar)
          setSpeedtype(e.data.speedtype)
          setDateFormat(e.data.dateFormat)
          setShowmoney(e.data.showmoney)
          break;
        case "UPDATE_MIC_DISTANCE":
          setTalkState((prev) => {
            return {
              ...prev,
              distance: e.data.distance
            }
          })
          break;
        case "SETTINGS_MENU":
          setSettingsMenu(e.data.state)
          break;
        case "HIDE_BODY":
          setShowUI(e.data.state);
          break;
        case "PLAYER_INCAR":
          setIncar(true)
          break;
        case "PLAYER_OUTCAR":
          setIncar(false)
          break;
        case "PAUSEMENU_STATE":
          setShowUI(!e.data.state)
          break;
        case "UPDATE_MIC":
          setTalkState((prev) => {
            return {
              ...prev,
              radio: e.data.radio,
              talking: e.data.state
            }
          })
          break;
        case "UPDATE_STATUS":
          setStatus({
            health: e.data.health,
            armour: e.data.armour,
            hunger: e.data.hunger,
            thirst: e.data.thirst,
            stress: e.data.stress,
            stamina: e.data.stamina,
            inwater: e.data.inwater,
          })
          break;
        case "PLAYER_JUMPED":
          setJumped(true)
          setTimeout(() => {
            setJumped(false)
          }, 1000)
          break;
        case "CINEMATIC_MODE":
          setCinematic(e.data.state)
          break;
        case "VEHICLE_STATUS":
          setCarStatus({
            speed: e.data.speed,
            fuel: e.data.fuel,
            gear: e.data.gear,
            rpm: e.data.rpm,
            maxgear: e.data.maxgear,

            belt: e.data.seatbelt,
            door: e.data.door,
            light: e.data.light,
            engine: e.data.engine,
            handbrake: e.data.handbrake,
          })
          break;
        case "UPDATE_CASH":
          setMoneyStates((prev) => {
            return {
              ...prev,
              cash: e.data.cash
            }
          })
          break;
        case "UPDATE_BANK":
          setMoneyStates((prev) => {
            return {
              ...prev,
              bank: e.data.bank
            }
          })
          break;
        case "UPDATE_JOB":
          setPlayerJob(e.data.job)
          break;
        default:break;
      }
    }
    window.addEventListener('message', mHandler)
    return () => {window.removeEventListener('message', mHandler)}
  }, [])

  useEffect(() => {
    const kHandler = e => {
      const key = e.key
      if (key == "Escape") {Emit('closeSettings', {}, () => {})}
    }

    window.addEventListener('keydown', kHandler)
    return () => {
      window.removeEventListener('keydown', kHandler)
    }
  }, [])

  useEffect(() => {
    Emit('ready', {}, () => {})
  }, [])

  return (
      cinematic ? (
        <>
          <div className="cinematic-top"/>
          <div className="cinematic-bottom" />
        </>
      ) : (
        <div className="app" data-hide={!showUI}>
          <ServerInfos money={moneyStates} job={playerJob} />
          {settingsMenu && <SettingsMenu />}
          <StatusHud status={status} talk={talkState} />
          {incar && (carHudType === "easy" ? <Carhud_Easy {...carStatus} /> : <Carhud_New {...carStatus} />)}
        </div>
      )

  )
}

export default App
