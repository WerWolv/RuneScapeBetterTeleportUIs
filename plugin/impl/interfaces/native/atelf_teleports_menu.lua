local TeleportMenu = require("impl/teleport_menu")
local NativeLayout = require("impl/interfaces/native/native_layout")

local AtelfTeleportsMenu = TeleportMenu:Extend()
AtelfTeleportsMenu.interface = AtelfTeleportsMenu
AtelfTeleportsMenu.cacheNativeSnapshot = true
AtelfTeleportsMenu.interfaceName = "ATELF_TELEPORTS (" .. id.Interface.ATELF_TELEPORTS .. ")"
AtelfTeleportsMenu.buttons = {
    "ELFCITY_TELE_LLETYA",
    "ELFCITY_TELE_ELUNED",
    "ELFCITY_TELE_TYRAS",
    "ELFCITY_TELE_POISON",
    "ELFCITY_TELE_DEATH",
    "ELFCITY_TELE_ELFCAMP",
    "ELFCITY_TELE_MUSHROOM",
    "ELFCITY_TELE_RESOURCE",
}

-- Discover the native quiver button by component identity rather than its changing display label.
function AtelfTeleportsMenu:ReadInterface()
    local window = ui.Interfaces:GetComponent(id.Component.ATELF_TELEPORTS__MAINMODAL_WINDOW)

    if window == nil or not window.visibleGlobal then
        return nil
    end

    local content = ui.Interfaces:GetComponent(id.Component.ATELF_TELEPORTS__MAINMODAL_WINDOW_CONTENT)
    local button = ui.Interfaces:GetComponent(id.Component.ATELF_TELEPORTS__ELFCITY_TELE_ELUNED)

    if content == nil or button == nil then
        return nil
    end

    local rows = {}
    for index, name in ipairs(self.buttons) do
        local control = ui.Interfaces:GetComponent(id.Component["ATELF_TELEPORTS__" .. name])
        if control ~= nil then
            rows[#rows + 1] = {
                index = index,
                labels = { [name] = true },
                row = control,
                click = control,
            }
        end
    end

    return {
        window = window,
        content = content,
        nativeRows = rows,
    }
end

-- Cached discovery owns identities; availability follows the live native buttons.
function AtelfTeleportsMenu:IsDisabled(row)
    return not row.click.visibleGlobal
end

-- These controls can live outside the window subtree; capture each override explicitly.
function AtelfTeleportsMenu:BeginInterface()
    local controls = {}

    for _, row in ipairs(self.session.menu.rows) do
        controls[#controls + 1] = row.click
    end

    local charges = ui.Interfaces:GetComponent(id.Component.ATELF_TELEPORTS__INFO_HOLDER_CHARGES)

    if charges ~= nil then
        controls[#controls + 1] = charges
    end

    self.session.nativeLayout = NativeLayout.FromControls(controls)
end

-- Track both button positioning and native artwork hidden by concrete menus.
function AtelfTeleportsMenu:Update(snapshot)
    self.session.nativeLayout:Apply(function()
        TeleportMenu.Update(self, snapshot)
    end)
end

function AtelfTeleportsMenu:ReleaseInterface()
    if self.session ~= nil and self.session.nativeLayout ~= nil then
        self.session.nativeLayout:Restore()
    end
end

-- Leave the client's layout untouched unless a concrete menu supplies an override.
function AtelfTeleportsMenu:CalculateLayout()
    return {}
end

-- Apply explicit overrides; empty layouts leave positioning to the client.
function AtelfTeleportsMenu:ApplyLayout(layout)
    for _, row in ipairs(self.session.menu.rows) do
        local control = row.click
        local position = layout and layout[row.entryKey]
        local overridden = position ~= nil and (position.x ~= nil or position.y ~= nil)

        if control ~= nil and overridden then
            assert(
                type(position.x) == "number" and type(position.y) == "number",
                "Native button position overrides require numeric x and y"
            )

            if control.visibleGlobal then
                control:SetPos(position.x, position.y)
            end
        end
    end
end

return AtelfTeleportsMenu
