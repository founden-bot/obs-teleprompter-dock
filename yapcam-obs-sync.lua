-- YapCam OBS Teleprompter Recording Companion (MIT License)
-- Drop into OBS Studio -> Tools -> Scripts -> +
-- Tracks OBS recording state (start, pause, stop), logs take duration,
-- and provides a quick button/hotkey to copy or launch your YapCam OBS Dock URL.
-- Live voice-following OBS Dock: https://yapcam.cc/dock
-- Setup guide & WebSocket voice-following: https://yapcam.cc/obs-dock

obs = obslua

local dock_url = "https://yapcam.cc/dock?wpm=145&size=24"
local log_takes = true
local take_started_at = nil
local take_count = 0

function script_description()
  return [[
<h2>YapCam OBS Teleprompter Companion (v2.0)</h2>
<p>Pairs with the free YapCam Custom Browser Dock (<code>https://yapcam.cc/dock</code>) inside OBS Studio.</p>
<ul>
  <li>Logs recording start, pause, and stop durations to OBS Script Log for faster YouTube and course editing.</li>
  <li>Reminds you to keep OBS WebSocket enabled (Tools &rarr; WebSocket Server Settings) so YapCam's dock starts scrolling automatically when you hit Record and follows your voice.</li>
</ul>
<p>Setup guide: <code>https://yapcam.cc/obs-dock</code> | Offline single-file dock: <code>teleprompter-dock.html</code></p>
]]
end

function script_properties()
  local props = obs.obs_properties_create()
  obs.obs_properties_add_text(props, "dock_url", "YapCam Dock URL", obs.OBS_TEXT_DEFAULT)
  obs.obs_properties_add_bool(props, "log_takes", "Log take timestamps and duration in Script Log")
  obs.obs_properties_add_button(props, "reset_counter", "Reset Session Take Counter", function()
    take_count = 0
    obs.script_log(obs.LOG_INFO, "[YapCam] Take counter reset to 0.")
    return true
  end)
  return props
end

function script_defaults(settings)
  obs.obs_data_set_default_string(settings, "dock_url", "https://yapcam.cc/dock?wpm=145&size=24")
  obs.obs_data_set_default_bool(settings, "log_takes", true)
end

function script_update(settings)
  dock_url = obs.obs_data_get_string(settings, "dock_url")
  log_takes = obs.obs_data_get_bool(settings, "log_takes")
end

local function on_event(event)
  if not log_takes then return end
  if event == obs.OBS_FRONTEND_EVENT_RECORDING_STARTED then
    take_count = take_count + 1
    take_started_at = os.time()
    obs.script_log(obs.LOG_INFO, string.format("[YapCam] Take #%d started (%s). Dock: %s", take_count, os.date("%H:%M:%S"), dock_url))
  elseif event == obs.OBS_FRONTEND_EVENT_RECORDING_PAUSED then
    obs.script_log(obs.LOG_INFO, string.format("[YapCam] Take #%d paused (%s).", take_count, os.date("%H:%M:%S")))
  elseif event == obs.OBS_FRONTEND_EVENT_RECORDING_UNPAUSED then
    obs.script_log(obs.LOG_INFO, string.format("[YapCam] Take #%d resumed (%s).", take_count, os.date("%H:%M:%S")))
  elseif event == obs.OBS_FRONTEND_EVENT_RECORDING_STOPPED then
    local elapsed = take_started_at and (os.time() - take_started_at) or 0
    obs.script_log(obs.LOG_INFO, string.format("[YapCam] Take #%d stopped (%ds total). Ready for next take.", take_count, elapsed))
    take_started_at = nil
  end
end

function script_load(settings)
  obs.obs_frontend_add_event_callback(on_event)
end
