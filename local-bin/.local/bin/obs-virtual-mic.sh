#!/usr/bin/env bash
# Create OBS virtual sink and mic if they don't exist

# Create virtual sink
pactl list short sinks | grep -q obs_sink || \
pactl load-module module-null-sink sink_name=obs_sink sink_properties=device.description=OBS_Sink

# Create virtual mic from sink monitor
pactl list short sources | grep -q obs_mic || \
pactl load-module module-remap-source master=obs_sink.monitor source_name=obs_mic source_properties=device.description=OBS_Microphone
