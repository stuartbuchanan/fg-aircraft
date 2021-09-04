# Link between the state system and Nasal autostart

setlistener("sim/signals/quickstart",  func { quickstart(); } );
setlistener("sim/signals/cold-and-dark",  func { cold_and_dark(); } );

# Bootstrap on initial load as the state overlay is applied before Nasal code is executed so
# the listeners above are created too late.
if (getprop("/sim/signals/quickstart") == 1) {
    quickstart();
}

if (getprop("/sim/signals/cold-and-dark") == 1) 
    cold_and_dark();