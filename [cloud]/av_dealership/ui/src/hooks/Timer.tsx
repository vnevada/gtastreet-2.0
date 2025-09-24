import { useState, useEffect } from "react";

interface TimerProps {
  deadline: number;
  expired: string;
  shortFormat?: boolean;
}

export const Timer = ({
  deadline,
  expired,
  shortFormat = false,
}: TimerProps) => {
  const [currentTime, setCurrentTime] = useState("");
  const [currentDeadline, setCurrentDeadline] = useState(deadline);

  const getTime = () => {
    deadline -= 1;
    setCurrentDeadline(deadline);
    setCurrentTime(formatTime(deadline, shortFormat));
  };

  const formatTime = (sec: number, short: boolean): string => {
    const hours = Math.floor(sec / 3600);
    const minutes = Math.floor((sec % 3600) / 60);
    const remainingSeconds = sec % 60;

    const formattedMinutes = short
      ? String(hours * 60 + minutes).padStart(2, "0") // total mins
      : String(minutes).padStart(2, "0");

    const formattedSeconds = String(remainingSeconds).padStart(2, "0");

    if (short) {
      return `${formattedMinutes}:${formattedSeconds}`;
    }

    const formattedHours = String(hours).padStart(2, "0");
    return `${formattedHours}:${formattedMinutes}:${formattedSeconds}`;
  };

  useEffect(() => {
    const interval = setInterval(() => getTime(), 1000);
    return () => clearInterval(interval);
  }, []);

  return (
    <div className="timer">{currentDeadline > 0 ? currentTime : expired}</div>
  );
};
