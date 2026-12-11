local font = imgui.load_font("meiryo.ttc", 20, {0x20, 0xFF, 0x3000, 0x30FF, 0})

local monster_names = {
    EM0001_00_0 = "リオレイア",
    EM0002_00_0 = "リオレウス",
    EM0002_50_0 = "ガーディアン・リオレウス",
    EM0005_00_0 = "グラビモス",
    EM0008_00_0 = "イャンクック",
    EM0009_00_0 = "ゲリョス",
    EM0021_00_0 = "ババコンガ",
    EM0022_00_0 = "ドドブランゴ",
    EM0070_00_0 = "ネルスキュラ",
    EM0071_00_0 = "ゴア・マガラ",
    EM0100_51_0 = "ガーディアン・アンジャナフ",
    EM0113_51_0 = "ガーディアン・オドガロン",
    EM0150_00_0 = "ドシャグマ",
    EM0150_50_0 = "ガーディアン・ドシャグマ",
    EM0151_00_0 = "バーラハーラ",
    EM0152_00_0 = "チャタカブラ",
    EM0153_00_0 = "ケマトリス",
    EM0154_00_0 = "ラバラ・バリナ",
    EM0155_00_0 = "ププロポル",
    EM0156_00_0 = "レ・ダウ",
    EM0157_00_0 = "ウズ・トゥナ",
    EM0158_00_0 = "ヌ・エグドラ",
    EM0159_00_0 = "アジャラカン",
    EM0160_00_0 = "アルシュベルド",
    EM0160_50_0 = "ガーディアン・アルシュベルド",
    EM0161_00_0 = "ヒラバミ",
    EM0162_00_0 = "ジン・ダハド",
    EM0163_00_0 = "シュ・ウー",
    EM0164_50_0 = "ゾ・シア",
}

local zero_time = {}
local HIDE_SECONDS = 180

re.on_frame(function()
    draw.text("Hello World", 50, 150, 0xFFFFFFFF)

    local pm = sdk.get_managed_singleton("app.PlayerManager")
    if pm == nil then
        draw.text("PM NG", 50, 180, 0xFF0000FF)
        return
    end

    local player = pm:call("getMasterPlayer")
    if player ~= nil then
        draw.text("Player OK", 50, 180, 0xFF00FF00)
        local go = player:get_field("<Object>k__BackingField")
        local tr = go:call("get_Transform")
        local pos = tr:call("get_Position")
        draw.text(string.format("X:%.1f Y:%.1f Z:%.1f", pos.x, pos.y, pos.z), 50, 210, 0xFF00FFFF)
    else
        draw.text("Player NG", 50, 180, 0xFF0000FF)
    end

    local em = sdk.get_managed_singleton("app.EnemyManager")
    if em == nil then
        return
    end
    local list = em:get_field("_EnemyList")
    local arr = list:get_field("_RawArray")
    if arr == nil then
        return
    end

    local count = 0
    local cc = 0
    local hc = 0
    local y = 270
    for i = 0, arr:get_size() - 1 do
        local info = arr:get_element(i)
        if info ~= nil then
            count = count + 1
            local holder = info:get_field("<Context>k__BackingField")
            if holder ~= nil then
                local ctx = holder:get_field("_Chara")
                if ctx ~= nil then
                    cc = cc + 1
                    local hm = ctx:call("get_HealthManager")
                    if hm ~= nil then
                        hc = hc + 1
                        local maxhp = hm:call("get_MaxHealth")
                        if maxhp ~= nil and maxhp > 1000 then
                            local hp = hm:call("get_Health")

                            local show = true
                            if hp <= 0 then
                                if zero_time[info] == nil then
                                    zero_time[info] = os.clock()
                                end
                                if os.clock() - zero_time[info] > HIDE_SECONDS then
                                    show = false
                                end
                            else
                                zero_time[info] = nil
                            end

                            if show then
                                local name = "?"
                                local chara = info:get_field("<Character>k__BackingField")
                                if chara ~= nil then
                                    local cgo = chara:call("get_GameObject")
                                    if cgo ~= nil then
                                        name = cgo:call("get_Name")
                                    end
                                end
                                local key = string.match(string.upper(name), "^(EM%d+_%d+_%d+)")
                                local label = monster_names[key] or key or name

                                local ratio = hp / maxhp
                                local color = 0xFFFF8800
                                if ratio < 0.25 then
                                    color = 0xFF0000FF
                                elseif ratio < 0.5 then
                                    color = 0xFF00FFFF
                                end

                                imgui.push_font(font)
                                draw.text(string.format("%s HP: %.0f / %.0f", label, hp, maxhp), 50, y, color)
                                imgui.pop_font()
                                y = y + 20
                            end
                        end
                    end
                end
            end
        end
    end
    draw.text("Enemy: " .. count .. " Chara: " .. cc .. " HM: " .. hc, 50, 240, 0xFFFF8800)
end)
re.on_frame(function()
    draw.text("Hello World", 50, 50, 0xFFFFFFFF)

    local pm = sdk.get_managed_singleton("app.PlayerManager")
    if pm == nil then
        draw.text("PM NG", 50, 80, 0xFFFF0000)
        return
    end

    local player = pm:call("getMasterPlayer")
    if player ~= nil then
        draw.text("Player OK", 50, 80, 0xFF00FF00)
        local go = player:get_field("<Object>k__BackingField")
        local tr = go:call("get_Transform")
        local pos = tr:call("get_Position")
        draw.text(string.format("X:%.1f Y:%.1f Z:%.1f", pos.x, pos.y, pos.z), 50, 110, 0xFFFFFF00)
    else
        draw.text("Player NG", 50, 80, 0xFFFF0000)
    end

    local em = sdk.get_managed_singleton("app.EnemyManager")
    if em == nil then
        return
    end
    local list = em:get_field("_EnemyList")
    local arr = list:get_field("_RawArray")
    if arr == nil then
        return
    end

    local count = 0
    local cc = 0
    local hc = 0
    local y = 170
    for i = 0, arr:get_size() - 1 do
        local info = arr:get_element(i)
        if info ~= nil then
            count = count + 1
            local holder = info:get_field("<Context>k__BackingField")
            if holder ~= nil then
                local ctx = holder:get_field("_Chara")
                if ctx ~= nil then
                    cc = cc + 1
                    local hm = ctx:call("get_HealthManager")
                    if hm ~= nil then
                        hc = hc + 1
                        local maxhp = hm:call("get_MaxHealth")
                        if maxhp ~= nil and maxhp > 1000 then
                            local hp = hm:call("get_Health")
                            draw.text("No." .. i .. " HP: " .. hp .. " / " .. maxhp, 50, y, 0xFFFF8800)
                            y = y + 20
                        end
                    end
                end
            end
        end
    end
    draw.text("Enemy: " .. count .. " Chara: " .. cc .. " HM: " .. hc, 50, 140, 0xFFFF8800)
end)
