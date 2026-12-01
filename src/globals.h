#pragma once

// Boiler-mounted thermocouple reads hotter than the water at the group head.
// Subtracted from every reading, so all temperatures below are water temperatures.
#define TEMP_OFFSET_C 7

#define WARMUP_THRESHOLD_CELCIUS 85

#define BREW_KP 60
#define BREW_KI 4
#define BREW_KD 50
#define BREW_GRAPH_TEMP_MIN 80
#define BREW_GRAPH_TEMP_MAX 120

#define STEAM_KP 100
#define STEAM_KI 10
#define STEAM_KD 25
#define STEAM_GRAPH_TEMP_MIN 100
#define STEAM_GRAPH_TEMP_MAX 160
#define STEAM_TEMP_SETPOINT 150.f
#define STEAM_PID_BAND_C 7

#define EMA_ALPHA 0.25

#define PID_PERIOD_MS 500
#define PWM_WINDOW_MS 1000
#define REPORTING_PERIOD_MS 1000

enum GagguinoMode {
    INVALID,
    WARMUP,
    BREW,
    STEAM
};

// Coffee art
const char ART[] PROGMEM = 
R"rawliteral(
                  (
                   )    (
           __...(------)-....__
       .-""      )   (         ""-.
  .-'``|--._          )        __.-|
 / .--.|  `""---.........---""`    |
 / /   |                           |
 | |   |                           |
  \ \  |                           |
   `\`\|                           |
     \ \                           /
     (__\                         /
  ..---""`\                      /`""---.
.-'        \                    /        "-.
:            `-.__        __.-'             :
:               ) ""---"" (                 :
 '._            `"--...--"`               _.'
   \""--..__                     __..--""/
    '._   """----.........----"""   _...'
       `""--..,,___________,,..--""`

)rawliteral";