#!/bin/bash
vncserver :1 -geometry 1280x720 -depth 24 2>/dev/null
websockify --web=/usr/share/novnc 6080 localhost:5901 &
echo "Desktop running on port 6080 - password: vscode"
