import { useState, useEffect, useContext, useRef } from "react";
import { Context } from "./ContextApi";

import { HiOutlineUser } from "react-icons/hi2";
import { LuCalendarRange, LuClock } from "react-icons/lu";
import { PiWallet, PiPiggyBank, PiBagSimple } from "react-icons/pi";


const ServerInfos = ({money, job}) => {
    const { playerID, clockType, dateFormat, showmoney } = useContext(Context)
    const clockTypeRef = useRef(clockType);
    const dateFormatRef = useRef(dateFormat);
    const [date, setDate] = useState({
        date: getFormattedDate(dateFormatRef.current),
        time: getFormattedTime(clockTypeRef.current)
    })

    useEffect(() => {
        clockTypeRef.current = clockType;
    }, [clockType]);

    useEffect(() => {
        dateFormatRef.current = dateFormat;
    }, [dateFormat]);

    useEffect(() => {
        const updateDate = () => {
            setDate({
                date: getFormattedDate(dateFormatRef.current),
                time: getFormattedTime(clockTypeRef.current)
            });
            setTimeout(updateDate, 1000);
        };

        updateDate();
        return () => clearTimeout(updateDate);
    }, []);

    function getFormattedTime(current) {
        let date = new Date()
        let hours = date.getHours()
        let minutes = date.getMinutes()

        if (current == "12") {
            let ampm = hours >= 12 ? 'PM' : 'AM'
            hours = hours % 12
            hours = hours ? hours : 12
            return `${hours}:${minutes <= 9 ? "0" + minutes : minutes} ${ampm}`
        }else if (current == "24") {
            return `${hours}:${minutes <= 9 ? "0" + minutes : minutes}`
        }
    }

    function getFormattedDate(current) {
        let dateFormat = current
        let date = new Date()
        let day = date.getDate()
        let month = date.getMonth() + 1
        let year = date.getFullYear()
        if (dateFormat == "dd/mm/yyyy") {
            return `${day}/${month <= 9 ? "0" + month : month}/${year}`
        }else if (dateFormat == "mm/dd/yyyy") {
            return `${month <= 9 ? "0" + month : month}/${day}/${year}`
        }else if (dateFormat == "yyyy/mm/dd") {
            return `${year}/${month <= 9 ? "0" + month : month}/${day}`
        }
    }

    const formatMoney = (value) => {
        let number = Number(value);
      
        if (number.toString().includes('e')) {
          number = number.toFixed(18).replace(/\.?0+$/, '');
        }
      
        return number
          .toString()
          .replace(/\B(?=(\d{3})+(?!\d))/g, '.');
    };

    return (
        <div className="right-top">
            <div className="server-stuff">
                <div className="informations">
                    <div className="box">
                        <HiOutlineUser id='icon' />
                        <span>#{playerID}</span>
                    </div>
                    <div className="calendar">
                        <div className="box">
                            <LuCalendarRange id='icon' />
                            <span>{date.date}</span>
                        </div>
                        <div className="box">
                            <LuClock id='icon' />
                            <span>{date.time}</span>
                        </div>
                    </div>
                </div>
                <img src='../../public/logo.png' />
            </div>
            {
                showmoney && (
                    <>
                        <div className="box">
                            <span>${formatMoney(money.cash)}</span>
                            <PiWallet id='icon' size={"2vh"} />
                        </div>
                        <div className="box">
                            <span>${formatMoney(money.bank)}</span>
                            <PiPiggyBank id='icon' size={"2vh"} />
                        </div>
                    </>
                )
            }
            <div className="box">
                <span>{job}</span>
                <PiBagSimple id='icon' size={"2vh"} />
            </div>
        </div>
    )
}

export default ServerInfos