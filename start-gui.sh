#!/bin/bash
mkdir -p ~/.vnc
echo "vscode" | vncpasswd -f > ~/.vnc/passwd
chmod 600 ~/.vnc/passwd
cat > ~/.vnc/xstartup << 'XEOF'
#!/bin/sh
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
exec startxfce4 &
XEOF
chmod +x ~/.vnc/xstartup
vncserver -kill :1 2>/dev/null; pkill -f websockify 2>/dev/null; sleep 1
vncserver :1 -geometry 1280x720 -depth 24
websockify --web=/usr/share/novnc 6080 localhost:5901 &
echo "Desktop running on port 6080 - password: vscode"
