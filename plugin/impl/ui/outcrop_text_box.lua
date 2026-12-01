local components = require("impl/ui/components")
local cleanup = require("impl/cleanup")

local OutcropTextBox = {}
OutcropTextBox.__index = OutcropTextBox
local shadowSize = 4

-- Width and height include the shadow and downward pointer. Colours use packed RGBA.
function OutcropTextBox.New(parent, options)
    options = options or {}
    local pointerHeight = options.pointerHeight or 8
    local backgroundColour = options.backgroundColour or 0x322E28FF
    local root = prettyui.NewComponent(ui.Layer, parent, { categoryID = "auto" })
    root:SetSize(options.width or 108, options.height or 56)
    root.clickthrough = true
    root.hidden = true

    for offset = shadowSize, 1, -1 do
        local shadow = prettyui.NewComponent(ui.Rectangle, root)
        shadow:SetPos(offset, offset)
        shadow:SetSize(-shadowSize, -shadowSize - pointerHeight, 1, 1)
        shadow.fill = true
        shadow.rgba = 0x00000030
        shadow.clickthrough = true
    end

    local panel = prettyui.NewComponent(ui.Layer, root)
    panel:SetSize(-shadowSize, -shadowSize - pointerHeight, 1, 1)
    panel.clickthrough = true

    local background = prettyui.NewComponent(ui.Rectangle, panel)
    background:SetSize(0, 0, 1, 1)
    background.fill = true
    background.rgba = backgroundColour
    background.clickthrough = true

    local border = prettyui.NewComponent(ui.Rectangle, panel)
    border:SetSize(0, 0, 1, 1)
    border.fill = false
    border.outlineThickness = 1
    border.rgba = 0x897952FF
    border.clickthrough = true

    local label = components.CenteredLabel(panel, options.font or id.Font.MUSEO_SANS_13PT_REGULAR)
    label:SetSize(0, 0, 1, 1)
    label.rgba = options.colour or 0xFFE3A3FF
    label.maxLines = options.maxLines or 0
    label.content = options.text or ""

    -- Overlap the bottom border so the pointer joins the panel.
    local pointer = prettyui.NewComponent(ui.Canvas, root)
    pointer:SetPos(-pointerHeight - shadowSize / 2, -pointerHeight - shadowSize - 1, 0.5, 1)
    pointer:SetSize(pointerHeight * 2 + shadowSize, pointerHeight + shadowSize + 1)
    pointer.clickthrough = true
    for offset = shadowSize, 1, -1 do
        pointer:AddTriangle(offset, offset, pointerHeight * 2 + offset, offset,
            pointerHeight + offset, pointerHeight + offset, 0x00000030)
    end
    pointer:AddTriangle(0, 0, pointerHeight * 2, 0, pointerHeight, pointerHeight, 0x897952FF)
    pointer:AddTriangle(2, 0, pointerHeight * 2 - 2, 0, pointerHeight, pointerHeight - 2, backgroundColour)

    return setmetatable({ root = root, label = label }, OutcropTextBox)
end

function OutcropTextBox:SetText(text)
    self.label.content = text
end

-- Centre the panel and pointer over an anchor, even when it has a different parent.
function OutcropTextBox:ShowAbove(anchor, text, gap)
    if text ~= nil then
        self:SetText(text)
    end
    local position, origin = anchor.xyGlobal, self.root.parent.xyGlobal
    self.root:SetPos(
        position.x - origin.x + (anchor.width - self.root.width + shadowSize) / 2,
        position.y - origin.y - self.root.height - (gap or 0)
    )
    self.root.hidden = false
    self.root:MoveToFront()
end

function OutcropTextBox:Hide()
    self.root.hidden = true
end

function OutcropTextBox:Destroy()
    cleanup.Release(self, "root")
    self.label = nil
end

return OutcropTextBox
