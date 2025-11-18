#!/bin/sh

### BEGIN INIT INFO
# Provides: esme-gpio26-toggle
# Required-Start: $remote_fs $time
# Required-Stop: $remote_fs $time
# Default-Start: 3 4 5
# Default-Stop: 0 1 2 6
# Short-Description: ESME GPIO#26 toggle service
### END INIT INFO

PROGRAM_PATH=/usr/bin/esme-gpio-toggle
PID_FILE_PATH=/tmp/esme-gpio-toggle.pid

case "$1" in 
    start   )   
        if [ -e $PID_FILE_PATH ]; then 
            echo "program already running!"
        else
            start-stop-daemon -S -b -x $PROGRAM_PATH -m -p $PID_FILE_PATH
            echo "start has occured"
        fi   
        ;;
    stop    )   
       
        if [ -e $PID_FILE_PATH ]; then 
            start-stop-daemon -K -x $PROGRAM_PATH -m -p $PID_FILE_PATH --remove-pidfile
            echo "stop has occured"
        else 
            echo "programm is not running!"
        fi
        ;;
    restart )   
        if [ -e $PID_FILE_PATH ]; then 
            start-stop-daemon -K -x $PROGRAM_PATH -m -p $PID_FILE_PATH --remove-pidfile 
            start-stop-daemon -S -b -x $PROGRAM_PATH -m -p $PID_FILE_PATH
            echo "restart has occured"  
        else
            echo "programm is not running!"
        fi
        ;;
    status  )
        pid=$(ps -C "esme-gpio-toggl" -o pid=)
        if [ -z "$pid" ]; then
            echo "Status of esme-gpio-toggle for GPIO#26: stopped"
        else
            echo "Status of esme-gpio-toggle for GPIO#26: running with PID=$pid"
        fi
        ;; 
    *       )   
        echo "Usage : esme-gpio26-toggle (start | stop | restart | status )"
        ;;
esac