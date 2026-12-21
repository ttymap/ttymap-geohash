-- Run from the repository root: lua5.4 test/algorithm.lua
package.path = "lua/?.lua;lua/?/init.lua;" .. package.path

local a = require "plugin.geohash.algorithm"
local failed = 0

local function check(name, got, want)
    if got ~= want then
        failed = failed + 1
        print(("FAIL %s\n  got  %s\n  want %s"):format(name, got, want))
    else
        print("ok   " .. name)
    end
end

-- Expected points from xkcd #426, the wiki's 30W compliance table,
-- and geohashing.site expedition pages (DJIA values from geo.crox.net).
local cases = {
    { "2005-05-26", "10458.68", 37.5, -122.5 },
    { "2008-05-27", "12479.63", 68.5, -30.5 },
    { "2008-05-27", "12620.90", 68.5, -29.5 },
    { "2026-10-02", "51241.18", 41.5, -87.5 },
    { "2026-10-02", "51008.36", -36.5, 144.5 },
    { "2026-10-08", "51406.44", 51.5, -0.5 },
}
local points = {}
for _, c in ipairs(cases) do
    local lat, lon = a.compute(c[1], c[2], a.graticule_of(c[3]), a.graticule_of(c[4]))
    points[#points + 1] = string.format("%.5f,%.5f", lat, lon)
end
check("matches published points", table.concat(points, " "),
    "37.85771,-122.54454 68.20968,-30.10144 68.12537,-29.57711 "
    .. "41.87718,-87.97394 -36.87241,144.51703 51.47908,-0.15883")

local g = a.graticule_of
check("djia date follows the 30W rule", table.concat({
    a.djia_date("2008-05-27", g(-30.0)),
    a.djia_date("2008-05-27", g(-29.5)),
    a.djia_date("2008-05-26", g(10.5)),
    a.djia_date("2026-03-01", g(139.7)),
    a.djia_date("2026-10-08", g(-0.2)),
    a.graticule_label(g(-0.5)),
    a.graticule_label(g(0.5)),
}, " "), "2008-05-27 2008-05-26 2008-05-26 2026-02-28 2026-10-07 -0 0")

os.exit(failed == 0 and 0 or 1)
