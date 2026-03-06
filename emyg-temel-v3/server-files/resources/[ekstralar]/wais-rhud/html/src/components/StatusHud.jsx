import { useEffect, useRef, useState, useContext } from 'react';
import ProgressBar from "progressbar.js";
import { Context } from './ContextApi';

import { FaMicrophone, FaMicrophoneSlash, FaHeart, FaHamburger, FaBrain, FaRunning, FaLungs, FaBroadcastTower   } from "react-icons/fa";
import { MdShield } from "react-icons/md";
import { BsFillDropletFill } from "react-icons/bs";

const StatusHud = ({status, talk}) => {
    const { Colors, showmapOnlyIncar, incar, jumped, useStress } = useContext(Context)
    const colors = Colors
    const container = document.querySelector(`${showmapOnlyIncar || incar ? '.progress-bars-incar' : '.progress-bars'}`)

    const [bars, setBars] = useState({
        hunger: {
          ref: useRef(null),
          progress: null,
        },
        thirst: {
          ref: useRef(null),
          progress: null,
        },
        stress: {
          ref: useRef(null),
          progress: null,
        },
        stamina: {
          ref: useRef(null),
          progress: null,
        },
        mic: {
          ref: useRef(null),
          progress: null,
        }
    })

    const adjustAlpha = (hex, alpha) => {
        hex = hex.replace(/^#/, '');
        let r = parseInt(hex.slice(0, 2), 16);
        let g = parseInt(hex.slice(2, 4), 16);
        let b = parseInt(hex.slice(4, 6), 16);
        let a = parseInt(hex.slice(6, 8), 16) / 255; // Alpha değerini 0 ile 1 arasına çevir
        a = Math.min(Math.max(alpha, 0), 1); // Min 0, max 1
        const newHex = `#${Math.round(r).toString(16).padStart(2, '0')}${Math.round(g).toString(16).padStart(2, '0')}${Math.round(b).toString(16).padStart(2, '0')}${Math.round(a * 255).toString(16).padStart(2, '0')}`;
        return newHex;
    }
    
    useEffect(() => {
        if (container === null) return;
        if (container.children.length < 5) return;

        const newBars = bars
        newBars.hunger.progress = new ProgressBar.Circle(bars.hunger.ref.current, {
            strokeWidth: 7,
            easing: 'easeInOut',
            duration: 250,  
            color: colors.hunger,
            trailColor: adjustAlpha(colors.hunger, 0.25),
            trailWidth: 7,
            svgStyle: null
        });
        
        newBars.hunger.progress.animate(0.5);
        
        newBars.thirst.progress = new ProgressBar.Circle(bars.thirst.ref.current, {
            strokeWidth: 7,
            easing: 'easeInOut',
            duration: 250,
            color: colors.thirst,
            trailColor: adjustAlpha(colors.thirst, 0.25),
            trailWidth: 7,
            svgStyle: null
        });
        
        newBars.thirst.progress.animate(0.5);
        

        newBars.stress.progress = new ProgressBar.Circle(bars.stress.ref.current, {
            strokeWidth: 7,
            easing: 'easeInOut',
            duration: 250,
            color: colors.stress,
            trailColor: adjustAlpha(colors.stress, 0.25),
            trailWidth: 7,
            svgStyle: null
        });
        
        newBars.stress.progress.animate(0.5);
        

        newBars.stamina.progress = new ProgressBar.Circle(bars.stamina.ref.current, {
            strokeWidth: 7,
            easing: 'easeInOut',
            duration: 250,
            color: colors.stamina,
            trailColor: adjustAlpha(colors.stamina, 0.25),
            trailWidth: 7,
            svgStyle: null
        });
        
        newBars.stamina.progress.animate(0.5);
        
        if (newBars.mic.progress == null) {
            newBars.mic.progress = new ProgressBar.Circle(bars.mic.ref.current, {
                strokeWidth: 7,
                easing: 'easeInOut',
                duration: 250,
                color: colors.mic,
                trailColor: adjustAlpha(colors.mic, 0.25),
                trailWidth: 7,
                svgStyle: null
            });
            
            newBars.mic.progress.animate(0.5);
        }else if (newBars.mic.progress != null) {
            newBars.mic.progress.destroy()
            newBars.mic.progress = new ProgressBar.Circle(bars.mic.ref.current, {
                strokeWidth: 7,
                easing: 'easeInOut',
                duration: 250,
                color: colors.mic,
                trailColor: adjustAlpha(colors.mic, 0.25),
                trailWidth: 7,
                svgStyle: null
            });
            
            newBars.mic.progress.animate(0.5);
        }
        
        setBars(newBars)
    }, [container])
    
    useEffect(() => {
        if (container === null) return;
        if (container.children.length < 5) return;

        bars.hunger.progress.path.style.stroke = colors.hunger;
        bars.hunger.progress.trail.style.stroke = adjustAlpha(colors.hunger, 0.25);

        bars.thirst.progress.path.style.stroke = colors.thirst;
        bars.thirst.progress.trail.style.stroke = adjustAlpha(colors.thirst, 0.25);

        if (useStress) {
            bars.stress.progress.path.style.stroke = colors.stress;
            bars.stress.progress.trail.style.stroke = adjustAlpha(colors.stress, 0.25);
        }

        bars.stamina.progress.path.style.stroke = colors.stamina;
        bars.stamina.progress.trail.style.stroke = adjustAlpha(colors.stamina, 0.25);

        bars.mic.progress.path.style.stroke = colors.mic;
        bars.mic.progress.trail.style.stroke = adjustAlpha(colors.mic, 0.25);
    }, [colors, showmapOnlyIncar, incar, useStress, container])

    useEffect(() => {
        if (container === null) return;
        if (container.children.length < 5) return;
        
        bars.hunger.progress.animate(status.hunger / 100);
        bars.thirst.progress.animate(status.thirst / 100);

        if (useStress) {
            bars.stress.progress.animate(status.stress / 100);
        }

        if (!showmapOnlyIncar || !incar) {
            bars.stamina.progress.animate(status.stamina / 100);
        }
    }, [status,  showmapOnlyIncar, incar, useStress, container])

    useEffect(() => {
        if (container === null) return;
        if (container.children.length < 5) return;
        bars.mic.progress.animate(talk.distance / 100);
    }, [talk, container])

    return (
        showmapOnlyIncar || incar ? (
            <>
                <div className="bars-incar">
                    <div className="bi health">
                        <div className="bi-inner"
                            style={{
                                width: `${status.health}%`
                            }}
                        ></div>
                    </div>
                    <div className="bi armour">
                        <div className="bi-inner"
                            style={{
                                width: `${status.armour}%`
                            }}
                        ></div>
                    </div>
                </div>

                <div className="progress-bars-incar">
                    <div className="status-bar" ref={bars.mic.ref} style={{
                        boxShadow: `0 0 2vh ${adjustAlpha(colors.mic, 0.25)}`
                    }}>
                        {
                            talk.radio ? (
                                <FaBroadcastTower  id='icon' color={colors.mic} 
                                    style={{
                                        marginLeft: '.2vh',
                                        filter: `drop-shadow(0 0 .5vh ${adjustAlpha(colors.mic, 0.25)})`
                                    }} 
                                />
                            ) : talk.talking 
                            ? 
                            <FaMicrophone id='icon'
                                style={{
                                    filter: `drop-shadow(0 0 .5vh ${adjustAlpha(colors.mic, 0.25)})`
                                }} color={colors.mic} 
                            /> 
                            : 
                            <FaMicrophoneSlash id='icon' 
                                style={{
                                    filter: `drop-shadow(0 0 .5vh ${adjustAlpha(colors.mic, 0.25)})`
                                }} color={adjustAlpha(colors.mic, 0.25)} 
                            />
                        }
                    </div>

                    <div className="status-bar" ref={bars.hunger.ref} style={{
                        boxShadow: `0 0 2vh ${adjustAlpha(colors.hunger, 0.25)}`
                    }}>
                        <FaHamburger id='icon' color={colors.hunger} style={{
                            filter: `drop-shadow(0 0 .5vh ${adjustAlpha(colors.hunger, 0.25)})`
                        }}/>
                    </div>

                    <div className="status-bar" ref={bars.thirst.ref} style={{
                        boxShadow: `0 0 2vh ${adjustAlpha(colors.thirst, 0.25)}`
                    }}>
                        <BsFillDropletFill id='icon' color={colors.thirst} style={{
                            filter: `drop-shadow(0 0 .5vh ${adjustAlpha(colors.thirst, 0.25)})`
                        }} />
                    </div>

                    <div className="status-bar" ref={bars.stress.ref} style={{
                        display: useStress ? 'flex' : 'none',
                        boxShadow: `0 0 2vh ${adjustAlpha(colors.stress, 0.25)}`
                    }}>
                        <FaBrain id='icon' color={colors.stress} style={{
                            filter: `drop-shadow(0 0 .5vh ${adjustAlpha(colors.stress, 0.25)})`
                        }} />
                    </div>

                    <div className="status-bar" ref={bars.stamina.ref} style={{
                        display: 'none',
                        boxShadow: `0 0 2vh ${adjustAlpha(colors.stamina, 0.25)}`
                    }}>
                        {status.inwater ? <FaLungs id='icon' /> : <FaRunning id='icon' />}
                    </div>
                </div>
            </>
        ) : (
            <div className={`left-wrapper ${jumped ? "jump" : null}`}>
                <div className="bars">          
                    <div className="bar health">
                        <FaHeart id='icon' />
                        <div className="bar-inbar">
                            <div className="inner health"
                                style={{
                                    width: `${status.health}%`
                                }}
                            ></div>
                        </div>
                    </div>
                    <div className="bar armour">
                        <MdShield id='icon' />
                        <div className="bar-inbar">
                            <div className="inner armour"
                                style={{
                                    width: `${status.armour}%`
                                }}
                            ></div>
                        </div>
                    </div>
                </div>
                <div className="progress-bars">
                    <div className="status-bar" ref={bars.mic.ref} style={{
                        boxShadow: `0 0 2vh ${adjustAlpha(colors.mic, 0.25)}`
                    }}>
                        {
                            talk.radio ? (
                                <FaBroadcastTower  id='icon' color={colors.mic} 
                                    style={{
                                        marginLeft: '.2vh',
                                        filter: `drop-shadow(0 0 .5vh ${adjustAlpha(colors.mic, 0.25)})`
                                    }} 
                                />
                            ) : talk.talking 
                            ? 
                            <FaMicrophone id='icon'
                                style={{
                                    filter: `drop-shadow(0 0 .5vh ${adjustAlpha(colors.mic, 0.25)})`
                                }} color={colors.mic} 
                            /> 
                            : 
                            <FaMicrophoneSlash id='icon' 
                                style={{
                                    filter: `drop-shadow(0 0 .5vh ${adjustAlpha(colors.mic, 0.25)})`
                                }} color={adjustAlpha(colors.mic, 0.25)} 
                            />
                        }
                    </div>

                    <div className="status-bar" ref={bars.hunger.ref} style={{
                        boxShadow: `0 0 2vh ${adjustAlpha(colors.hunger, 0.25)}`
                    }}>
                        <FaHamburger id='icon' color={colors.hunger} style={{
                            filter: `drop-shadow(0 0 .5vh ${adjustAlpha(colors.hunger, 0.25)})`
                        }}/>
                    </div>

                    <div className="status-bar" ref={bars.thirst.ref} style={{
                        boxShadow: `0 0 2vh ${adjustAlpha(colors.thirst, 0.25)}`
                    }}>
                        <BsFillDropletFill id='icon' color={colors.thirst} style={{
                            filter: `drop-shadow(0 0 .5vh ${adjustAlpha(colors.thirst, 0.25)})`
                        }} />
                    </div>

                    <div className="status-bar" ref={bars.stress.ref} style={{
                        display: useStress ? 'flex' : 'none',
                        boxShadow: `0 0 2vh ${adjustAlpha(colors.stress, 0.25)}`
                    }}>
                        <FaBrain id='icon' color={colors.stress} style={{
                            filter: `drop-shadow(0 0 .5vh ${adjustAlpha(colors.stress, 0.25)})`
                        }} />
                    </div>

                    <div className="status-bar" ref={bars.stamina.ref} style={{
                        boxShadow: `0 0 2vh ${adjustAlpha(colors.stamina, 0.25)}`
                    }}>
                        {status.inwater ? <FaLungs id='icon' /> : <FaRunning id='icon' />}
                    </div>
                </div>
            </div>
        )
        
    )
}

export default StatusHud;