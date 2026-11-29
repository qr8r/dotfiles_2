#!/usr/bin/env bash

state=$(timeout 3 piactl get connectionstate 2>/dev/null) || state=Unavailable
case "$state" in
  Connected) class=connected ;;
  Disconnected|Connecting|Interrupted|Reconnecting|DisconnectingToReconnect|Disconnecting)
    class=disconnected ;;
  *) state=Unavailable; class=disconnected ;;
esac

printf '{"text":"󰒃","tooltip":"PIA: %s","class":"%s"}\n' "$state" "$class"
