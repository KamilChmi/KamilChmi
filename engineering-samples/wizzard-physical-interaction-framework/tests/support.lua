local T = { suites = {}, passed = 0, failed = 0 }

local function value(v)
  return type(v) == "string" and string.format("%q", v) or tostring(v)
end

function T.eq(actual, expected, context)
  if actual ~= expected then
    error((context and (context .. ": ") or "") .. "expected " .. value(expected) ..
      ", got " .. value(actual), 2)
  end
  return actual
end

function T.good(v, context)
  if not v then error(context or ("expected truthy, got " .. value(v)), 2) end
  return v
end

function T.falsy(v, context)
  if v then error(context or ("expected falsy, got " .. value(v)), 2) end
  return v
end

function T.match(v, pattern, context)
  if type(v) ~= "string" or not v:match(pattern) then
    error(context or (value(v) .. " does not match " .. value(pattern)), 2)
  end
  return v
end

function T.case(name, fn)
  assert(type(name) == "string" and type(fn) == "function")
  assert(T.active, "register a suite first")
  T.active.cases[#T.active.cases + 1] = { name = name, fn = fn }
end

function T.suite(name, register)
  local suite = { name = name, cases = {}, passed = 0, failed = 0, elapsed = 0 }
  T.suites[#T.suites + 1] = suite
  T.active = suite
  register(T)
  T.active = nil
  assert(#suite.cases > 0, "empty suite: " .. name)
end

local function xml(v)
  return tostring(v):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
    :gsub('"', "&quot;"):gsub("'", "&apos;")
end

function T.run(path)
  print(_VERSION .. " | WIZZARD Physical Interaction Framework tests")
  for _, suite in ipairs(T.suites) do
    local start = os.clock()
    for i, test in ipairs(suite.cases) do
      local before = os.clock()
      local ok, err = xpcall(test.fn, debug.traceback)
      test.elapsed = os.clock() - before
      if ok then
        suite.passed = suite.passed + 1
        print(("PASS [%s %02d] %s"):format(suite.name, i, test.name))
      else
        test.error = err
        suite.failed = suite.failed + 1
        print(("FAIL [%s %02d] %s\n%s"):format(suite.name, i, test.name, err))
      end
    end
    suite.elapsed = os.clock() - start
    T.passed = T.passed + suite.passed
    T.failed = T.failed + suite.failed
    print(("SUITE %s passed=%d failed=%d"):format(suite.name, suite.passed, suite.failed))
  end
  print(("TOTAL passed=%d failed=%d (not a FiveM runtime result)"):format(T.passed, T.failed))
  if path then
    local f = assert(io.open(path, "wb"))
    f:write(('<?xml version="1.0" encoding="UTF-8"?>\n<testsuites tests="%d" failures="%d">\n')
      :format(T.passed + T.failed, T.failed))
    for _, suite in ipairs(T.suites) do
      f:write(('<testsuite name="%s" tests="%d" failures="%d" time="%.6f">\n')
        :format(xml(suite.name), #suite.cases, suite.failed, suite.elapsed))
      for _, test in ipairs(suite.cases) do
        f:write(('<testcase classname="%s" name="%s" time="%.6f">')
          :format(xml(suite.name), xml(test.name), test.elapsed))
        if test.error then f:write('<failure>', xml(test.error), '</failure>') end
        f:write('</testcase>\n')
      end
      f:write('</testsuite>\n')
    end
    f:write('</testsuites>\n')
    assert(f:close())
  end
  return T.failed == 0
end

return T
