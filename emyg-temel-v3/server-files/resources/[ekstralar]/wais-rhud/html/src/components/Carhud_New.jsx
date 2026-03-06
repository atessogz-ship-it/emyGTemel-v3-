import { useState, useMemo, useContext } from "react";
import { Context } from './ContextApi';
import { BsFillFuelPumpFill } from "react-icons/bs";

const Carhud_New = (content) => {
    const { speedtype } = useContext(Context)
    const [barStatus, setBarStatus] = useState(400)
    const [fuelStatus, setFuelStatus] = useState(772)

    useMemo(() => {
        const xx = (content.speed * (speedtype == "kmh" ? 3.6 : 2.23) + 400) * (content.speed > 0 ? 1.15 : 1)
        setBarStatus(xx <= 780 ? xx  : 780)
    }, [content.speed])

    useMemo(() => {
        const xFuel = 772 + (content.fuel * 1.16)
        setFuelStatus(xFuel)
    }, [content.fuel])

    return (
        <div className="old-carhud">
            <svg viewBox="0 0 230 230">
                <path className="old-carhud-sb" stroke={'#fff'} opacity={0.25} d="M57.625 206.164s-46.921-30.806-46.921-90.633c0-59.828 46.133-105.219 109.483-105.219 63.351 0 88.63 47.921 88.63 47.921"></path>
                <path className="old-carhud-sp" style={{
                    strokeDasharray: barStatus
                }} stroke={'#fff'} d="M57.625 206.164s-46.921-30.806-46.921-90.633c0-59.828 46.133-105.219 109.483-105.219 63.351 0 88.63 47.921 88.63 47.921"></path>
            </svg>
            
            <div className="old-carhud-fuel">
                <svg viewBox="0 0 230 230">
                    <path className="old-carhud-fb" stroke={'#fff'} opacity={0.25} d="M6.16935 118.013C16.5177 100.089 21.9656 79.7575 21.9656 59.0609C21.9656 38.3643 16.5177 18.0323 6.16936 0.108491L0.553387 3.35087C10.3325 20.2889 15.4808 39.5026 15.4808 59.0609C15.4808 78.6192 10.3325 97.8329 0.553377 114.771L6.16935 118.013Z "></path>
                    <path className="old-carhud-fp" strokeDasharray={fuelStatus} stroke={'#fff'} d="M6.16935 118.013C16.5177 100.089 21.9656 79.7575 21.9656 59.0609C21.9656 38.3643 16.5177 18.0323 6.16936 0.108491L0.553387 3.35087C10.3325 20.2889 15.4808 39.5026 15.4808 59.0609C15.4808 78.6192 10.3325 97.8329 0.553377 114.771L6.16935 118.013Z "></path>
                </svg>
                <BsFillFuelPumpFill className="icon" style={{
                    color: '#fff'
                }} />
            </div>

            <div className="old-carhud-sc">
                <div className="old-carhud-gears">
                    <span style={{opacity: content.gear -1 == -1 && content.rpm > 2 ? "0" : "1"}}>
                        {content.gear-1 == -1 ? "R" : content.gear-1 == 0 ? "N" : content.gear - 1}
                    </span>
                    <span id="now-gear">
                        {content.gear == 0 && content.rpm < 3 ? "N" : content.gear -1 == -1 && content.rpm > 2 ? "R" : content.gear}
                    </span>
                    <span style={{opacity: content.gear == content.maxgear ? "0" : "1"}}>
                        {content.gear + 1 <= content.maxgear ? content.gear + 1 : ""}
                    </span>
                </div>
                <div className="old-carhud-speed">
                    <span style={{
                        color: '#fff'
                    }}>{parseInt(content.speed * (speedtype == "kmh" ? 3.6 : 2.23))}</span>
                </div>
                <span>{speedtype == "kmh" ? "km/h" : "mp/h"}</span>
            </div>

            <div className="old-carhud-icons top">
                {
                    !content.disableBelt && (
                        <img src={`${content.belt ? "../../../public/images/belt-on.png" : "../../../public/images/belt.png"}`} />
                    )
                }
                <img src={content.door     ? "../../../public/images/door-on.png"  : "../../../public/images/door.png"} />
                <img src={content.light    ? "../../../public/images/lights-on.png" : "../../../public/images/lights.png"} />
            </div>

            <div className="old-carhud-icons bottom">
                <img style={{width: "2.5vh"}} src={content.engine ? "../../../public/images/engine-on.png" : "../../../public/images/engine.png"} />
                <img src={content.handbrake ? "../../../public/images/brake-on.png" : "../../../public/images/brake.png"} />
            </div>

        </div>
    )
}

export default Carhud_New;