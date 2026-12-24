-- monitor configuration
-- monitor=desc:[DESCRIPTION],resolution@refresh-rate,position,scale,transform,rotation

HOME_HORIZONTAL_MONITOR = "desc:AOC 27G2G4 GYGLAHA242374"
HOME_VERTICAL_MONITOR = "desc:Hewlett Packard HP Z23i 3CQ4513C16"
DRAMPA_MONITOR = "desc:Hewlett Packard HP 22cw 6CM5320GZ2@60"
CONKELDURR_MONITOR = "desc:AU Optronics 0x243D"
SERPERIOR_MONITOR = "desc:LG Display 0x075C"

function GetHostname()
    local f = io.popen ("cat /etc/hostname")
    local hostname = f:read("*a") or ""
    f:close()
    hostname =string.gsub(hostname, "\n$", "")
    return hostname
end

-- main configuration
local function configure_monitors()
    local hostname = GetHostname()
    if not (hl.get_monitor(HOME_HORIZONTAL_MONITOR) and hl.get_monitor(HOME_VERTICAL_MONITOR)) then
      if hostname == "drampa" then
        hl.monitor({output = DRAMPA_MONITOR, mode = "1920x1080", position = "0x0", scale = 1 })
      end
      if hostname == "conkeldurr" then
        hl.monitor({output = CONKELDURR_MONITOR,disabled = false, mode = "1920x1080@60", position = "0x0", scale = 1.5 })
      end
      if hostname == "serperior" then
        hl.monitor({output = SERPERIOR_MONITOR,disabled = false, mode = "2560x1600@120", position = "0x0", scale = 1.60 })
      end
    else
      -- home monitor
      hl.monitor({output = HOME_HORIZONTAL_MONITOR, mode = "1920x1080@144", position = "0x0", scale = 1 })
      -- home vertical monitor
      hl.monitor({output = HOME_VERTICAL_MONITOR, mode = "1920x1080@60", position = "-1080x0", scale = 1,transform = 1 })
      -- lock workspaces to specific monitors
      hl.workspace_rule({ workspace = "1", monitor = HOME_HORIZONTAL_MONITOR, default = true })
      hl.workspace_rule({ workspace = "6", monitor = HOME_HORIZONTAL_MONITOR, default = true })
      hl.workspace_rule({ workspace = "8", monitor = HOME_VERTICAL_MONITOR, default = true })
      hl.workspace_rule({ workspace = "9", monitor = HOME_VERTICAL_MONITOR, default = true })
      hl.workspace_rule({ workspace = "10", monitor = HOME_VERTICAL_MONITOR, default = true })
      if hostname == "conkeldurr" then
        hl.monitor({output = CONKELDURR_MONITOR,disabled = true, mode = "1920x1080@60", position = "0x0", scale = 1.5 })
      end
      if hostname == "serperior" then
        hl.monitor({output = SERPERIOR_MONITOR,disabled = true, mode = "2560x1600@120", position = "0x0", scale = 1.60 })
      end
    end
end

hl.on("monitor.added", function()
  configure_monitors()
end)

hl.on("config.reloaded", function()
  configure_monitors()
end)

hl.on("monitor.removed", function()
  configure_monitors()
end)
