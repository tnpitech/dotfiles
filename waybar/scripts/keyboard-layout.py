#!/usr/bin/env python3
"""Waybar custom module: current keyboard layout on Umbriel.

Follows `umbriel subscribe keyboard_layout`, which emits the current state
on connect and a JSON event on every layout switch. Reconnects if the
compositor restarts.
"""

import json
import subprocess
import sys
import time

LABELS = {
    "English (US)": "us",
    "Thai": "th",
}


def label(name: str) -> str:
    return LABELS.get(name, name[:2].upper())


def emit(data: dict) -> None:
    names = data.get("names", [])
    index = data.get("current_index", 0)
    if not names:
        return
    name = names[index]
    print(
        json.dumps(
            {
                "text": label(name),
                "tooltip": name,
                "class": label(name).lower(),
            }
        ),
        flush=True,
    )


def main() -> None:
    while True:
        try:
            proc = subprocess.Popen(
                ["umbriel", "subscribe", "keyboard_layout"],
                stdout=subprocess.PIPE,
                stderr=subprocess.DEVNULL,
                text=True,
            )
            for line in proc.stdout:
                try:
                    event = json.loads(line)
                except json.JSONDecodeError:
                    continue
                if event.get("event") == "keyboard_layout":
                    emit(event.get("data", {}))
            proc.wait()
        except OSError:
            pass
        time.sleep(2)


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        sys.exit(0)
