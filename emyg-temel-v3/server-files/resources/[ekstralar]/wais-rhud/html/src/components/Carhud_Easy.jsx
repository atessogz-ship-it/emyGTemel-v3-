import { FaGasPump  } from "react-icons/fa";
import { Context } from './ContextApi';
import { useContext } from "react";

const Carhud_Easy = (carStatus) => {
    const { speedtype } = useContext(Context)

    return (
        <div className="carhud">
            <div className="speed">
                <span>{parseInt(carStatus.speed * (speedtype == "kmh" ? 3.6 : 2.23))}</span>
                <span>{speedtype == "kmh" ? "km/h" : "mp/h"}</span>
            </div>
            <div className="symbols">
                <img src={`../public/images/${carStatus.belt ? "belt-on" : "belt"}.png`} />
                <img style={{width: "1.25vh"}} src={`../public/images/${carStatus.light ? "lights-on" : "lights"}.png`} />
                <img src={`../public/images/${carStatus.engine ? "engine-on" : "engine"}.png`} />
                <FaGasPump id='icon'/>
            </div>
            <div className="fuel">
                <div className={`fuel-inner ${carStatus.fuel <= 30 ? "low" : null}`} style={{
                    width: `${carStatus.fuel}%`
                }}/>
            </div>
        </div>
    )
}

export default Carhud_Easy;