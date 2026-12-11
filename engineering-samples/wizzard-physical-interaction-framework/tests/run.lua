-- Launch from any directory with the path to this script. No FiveM or test dependencies.
local tests = (arg[0] or ""):match("^(.*[/\\])") or "./"
local T = dofile(tests .. "support.lua")
T.root = tests .. "../"
T.resource = T.root .. "resources/wizzard_interaction/"
local mode, junit = "all", nil
local i = 1
while i <= #arg do
  local value = arg[i]
  if value == "--junit" then
    i = i + 1
    junit = assert(arg[i], "--junit requires a file path")
  elseif value == "all" or value == "core" or value == "mock" then
    mode = value
  else
    error("usage: lua tests/run.lua [all|core|mock] [--junit output.xml]", 0)
  end
  i = i + 1
end
local function invoke(file, category)
  local register, err = loadfile(tests .. file)
  if not register then error(err, 0) end
  T.suite(category, assert(register()))
end
if mode == "all" or mode == "core" then
  invoke("core.lua", "Core lifecycle")
end
if mode == "all" or mode == "mock" then
  invoke("server_runtime.lua", "Mocked FiveM server")
  invoke("client_runtime.lua", "Mocked FiveM client")
end
os.exit(T.run(junit) and 0 or 1)
