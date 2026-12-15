// ==================================================
// Doom SourcePort Autosplitter Script - Version: 1.5
// ==================================================
// This script acts as an autosplitter for LiveSplit when used with compatible Doom sourceports.
// The autosplitter operates in either RTA (realtime) or IGT (gametime) modes (as set in the LiveSplit GUI)

// =================
// State Definitions
// =================
// Define states to provide memory addresses for different sourceport versions
// To allow compatibility for a new or additional versions of a sourceport an associated state block must be added 

// ===========================
// dsda-doom State Definitions
// ===========================
state("dsda-doom", "dsda-doom_0.30.2") {
    int gametic: 0x9B61D0;
    int gamestate: 0x76BA28;
    int map: 0x768CC4;
    int attempt: 0x746728;
    int isMenuOpen: 0x9D7D8C;
    int isDemoPlaying: 0x87E75C;
}

state("dsda-doom", "dsda-doom_0.30.1") {
    int gametic: 0x9AE3B0;
    int gamestate: 0x763C48;
    int map: 0x9D2280;
    int attempt: 0x848BE8;
    int isMenuOpen: 0x9CFF8C;
    int isDemoPlaying: 0x9D2390;
}

state("dsda-doom", "dsda-doom_0.30.0") {
    int gametic: 0x99A810;
    int gamestate: 0x753B58;
    int map: 0x750DF4;
    int attempt: 0x730728;
    int isMenuOpen: 0x9BC3EC;
    int isDemoPlaying: 0x9BE904;
}

state("dsda-doom", "dsda-doom_0.29.4") {
    int gametic: 0xAEDB90;
    int gamestate: 0x8A3FA8;
    int map: 0x8A1244;
    int attempt: 0x881728;
    int isMenuOpen: 0xB0F74C;
    int isDemoPlaying: 0xB11C78;
}

state("dsda-doom", "dsda-doom_0.29.3") {
    int gametic: 0xB11090;
    int gamestate: 0x88BE90;
    int map: 0xB34F40;
    int attempt: 0x970B88;
    int isMenuOpen: 0xB32C4C;
    int isDemoPlaying: 0xB35164;
}

state("dsda-doom", "dsda-doom_0.29.0") {
    int gametic: 0x97EF70;
    int gamestate: 0x732590;
    int map: 0x72F7B4;
    int attempt: 0x8182EC;
    int isMenuOpen: 0x9A0B4C;
    int isDemoPlaying: 0x9A3064;
}

state("dsda-doom", "dsda-doom_0.28.3") {
    int gametic: 0x96CA90;
    int gamestate: 0x71FEF0;    
    int map: 0x71D114;
    int attempt: 0x810AD0;
    int isMenuOpen: 0x98E7DC;
    int isDemoPlaying: 0x990BE8;
}

// ======================
// woof State Definitions
// ======================
state("woof", "woof_64_16.0.0") {
    int gametic: 0xB44074;
    int gamestate: 0x8AE408;
    int map: 0x8E42E8;
    int attempt: 0xA76168;
    int isMenuOpen: 0xA75668;
    int isDemoPlaying: 0xB47AA0;
}

state("woof", "woof_32_16.0.0") {
    int gametic: 0x9E5D34;
    int gamestate: 0x76A0DC;
    int map: 0x9E8C64;
    int attempt: 0x91EE0C;
    int isMenuOpen: 0x91E3C0;
    int isDemoPlaying: 0x9E9350;
}

// ===========================
// nyan-doom State Definitions
// ===========================
state("nyan-doom", "nyan-doom_1.6.2") {
    int gametic: 0xA3C990;
    int gamestate: 0x7AB2A0;
    int map: 0x7A6F84;
    int attempt: 0x76F294;
    int isMenuOpen: 0xA5E5AC;
    int isDemoPlaying: 0xA60CE4;
}

// =============================
//  crispy-doom State Definitions
// =============================
state("crispy-doom", "crispy-doom_7.2.0") {
    int gametic: 0x127EF0;
    int gamestate: 0x85660;
    int map: 0x1C495C;
    int attempt: 0x1C4990;
    int isMenuOpen: 0x1C3C44;
    int isDemoPlaying: 0x1C41D4;
}

// =================================
//  crispy-heretic State Definitions
// =================================
state("crispy-heretic", "crispy-heretic_7.2.0") {
    int gametic: 0xE5EF0;
    int gamestate: 0x17B1CC;
    int map: 0x17B1BC;
    int attempt: 0x17B1D4;
    int isMenuOpen: 0x17B1B4;
    int isDemoPlaying: 0x17A868;
}

// =================================
//  crispy-hexen State Definitions
// =================================
state("crispy-hexen", "crispy-hexen_7.2.0") {
    int gametic: 0x38F420;
    int gamestate: 0x390838;
    int attempt: 0x390840;
    int isMenuOpen: 0x1A2214;
}

// Runs once when a compatible process is found
init
{ 
	// Autodetect source-port and its version based on process name and its memory size
    // This is used to determine the state (memory addresses) to use
    // To allow compatibility for an additional source-port or version of a source-port an associated if / else if block must be added
    // If a compatible version is not detected the default state will be used (the first state with the correct process name)
	
    string process_name = modules.First().ModuleName;
    vars.process_name = process_name;
    string memory_size = Convert.ToString(modules.First().ModuleMemorySize, 16);
	
    // dsda-doom logic block
    if (process_name == "dsda-doom.exe") {
        if (memory_size == "a1e000")
            version = "dsda-doom_0.28.3";
        else if (memory_size == "a30000")
            version = "dsda-doom_0.29.0";
        else if (memory_size == "bcd000")
            version = "dsda-doom_0.29.3";
        else if (memory_size == "bc0000")
            version = "dsda-doom_0.29.4";
        else if (memory_size == "a6c000")
            version = "dsda-doom_0.30.0";
        else if (memory_size == "a7f000")
            version = "dsda-doom_0.30.1";
        else if (memory_size == "a88000")
            version = "dsda-doom_0.30.2";
        else version = "UNKNOWN";
        }
    
    // woof logic block
    else if (process_name == "woof.exe") {
        if (memory_size == "bcd000")
            version = "woof_64_16.0.0";
        else if (memory_size == "a5d000")
            version = "woof_32_16.0.0";
        else version = "UNKNOWN";
        }
    
    // nyan-doom logic block
    else if (process_name == "nyan-doom.exe") {
        if (memory_size == "b46000")
            version = "nyan-doom_1.6.2";
        else version = "UNKNOWN";
        }

    // crispy-doom logic block
    else if (process_name == "crispy-doom.exe") {
        if (memory_size == "3c5000")
            version = "crispy-doom_7.2.0";
        else version = "UNKNOWN";
        } 

    // crispy-heretic logic block
    else if (process_name == "crispy-heretic.exe") {
        if (memory_size == "374000")
            version = "crispy-heretic_7.2.0";
        else version = "UNKNOWN";
        }

    // crispy-hexen logic block
    else if (process_name == "crispy-hexen.exe") {
        if (memory_size == "3cb000")
            version = "crispy-hexen_7.2.0";
        else version = "UNKNOWN";
        }

    print(process_name + " version: " + version + " with memory size: " + memory_size + " detected.");
    // If valid Sourceport found but not a compatible version then show error
    if (version == "UNKNOWN") {
        MessageBox.Show("A compatible version of the " + process_name.Substring(0, process_name.Length - 4) + " sourceport has not been found! \n\nCheck list of supported versions in the readme file and consider raising a request for this version to be added. \n\nFor further information see the GitHub repository: \nhttps://github.com/danieltanner44/dsda-doom-autosplitter", "Autosplitter Error - Unsupported Sourceport Version", MessageBoxButtons.OK, MessageBoxIcon.Error);
    }

}

// Runs once when script is loaded
startup {
    vars.totalGameTime = 0;
    // Force Game Time timing method (used by both IGT and RTA in this script)
    timer.CurrentTimingMethod = TimingMethod.GameTime;
    settings.Add("GameTime Mode", true, "Toggle on for GameTime Mode and off for RealTime Mode");
    settings.SetToolTip("GameTime Mode", "Toggle On - The timing mode is In Game Time (IGT)\nToggle Off - The timing mode is Real Time Attack (RTA)\n\nNote: Automatic resets only occur if demo recording is active!");
}

// Runs continually until start condition is met
start {
    // Start only when all pause/menu indicators are gone.
    if (current.isMenuOpen == 0 && current.gamestate == 0) {
        vars.totalGameTime = 0f;
        // In RTA mode, we need to add one tic every level start because DOOM
        if (!settings["GameTime Mode"]) {
            vars.totalGameTime += 1;
        }
                
        return true;
    }
}

split {
    // Split on change of gamestate (intermission or map changes)
    if (current.gamestate != 0 && old.gamestate == 0) {
        // In RTA mode we need to add one tic every level start because DOOM
        if (!settings["GameTime Mode"]) {
            vars.totalGameTime += 1;
        }
        // In IGT mode this is where we add the current level time to the running total.
        else {
            // Use integer division to truncate the ms to match traditional DOOM timing.
            vars.totalGameTime += current.gametic / 35;
        }

        return true;
    }
}

reset {
    // Reset if demo attempt number increments - there is no automatic reset if a demo is not being recorded
    if (current.attempt > old.attempt) {
        return true;
    }

    return false;
}

gameTime {
    // In RTA mode we keep a running total time using delta time because we can no longer
    // rely solely on the level time (for example, to account for saving/loading). 
    if (!settings["GameTime Mode"]) {
        int delta = current.gametic - old.gametic;
        if (delta < 0) {
            delta = 0;
        }
        vars.totalGameTime += delta;

        return TimeSpan.FromSeconds(vars.totalGameTime / 35f);
    }
    // In IGT mode we display the running total + current level time
    // Milliseconds are truncated to follow traditional DOOM timing
    else {
        if (vars.process_name != "crispy-hexen.exe") {
            // Just return current total during intermissions.
            // NOTE: Waits one refresh to let the split block run first. 
            if (current.gamestate != 0 && old.gamestate != 0) {
                return TimeSpan.FromSeconds(vars.totalGameTime);
            }

            return TimeSpan.FromSeconds(vars.totalGameTime + current.gametic / 35);
        }
        else {
            return TimeSpan.FromSeconds(current.gametic / 35);
        }
    }
}

isLoading {
    return true;
}

onReset {
    vars.totalGameTime = 0f;
}