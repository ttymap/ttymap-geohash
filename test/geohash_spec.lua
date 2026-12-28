local t = require "ttymap.test"

local function has(text) return t.screen():find(text, 1, true) ~= nil end

describe("geohash", function()
    it("runs each command on the key ttymap.keymap.set binds to its id", function()
        ttymap.keymap.set("geohash_today", "Y")
        ttymap.keymap.set("geohash_center", "U")
        require "plugin.geohash"
        t.http("ipapi.co", '{"latitude":35.68,"longitude":139.76}')
        t.http("geo.crox.net", "50000.00")
        t.keys("Y")
        t.step(2)
        assert(has("geohash · " .. os.date("%Y-%m-%d")), "today")
        t.keys("U")
        assert(has("date (YYYY-MM-DD, empty = today)"), "center")
    end)
end)
