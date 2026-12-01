local components = require("impl/ui/components")
local cleanup = require("impl/cleanup")

local OutcropTextBox = {}
OutcropTextBox.__index = OutcropTextBox
OutcropTextBox.shadowSize = 4
OutcropTextBox.pointerHeight = 8
local shadowSize = OutcropTextBox.shadowSize

-- Width and height include the shadow and pointer. The side names the panel edge
-- bearing the pointer; bottom remains the default for the quiver charge counter.
function OutcropTextBox.New(parent, options)
    options = options or {}
    local pointerHeight = options.pointerHeight or OutcropTextBox.pointerHeight
    local backgroundColour = options.backgroundColour or 0x322E28FF
    local root = prettyui.NewComponent(ui.Layer, parent, { categoryID = "auto" })
    root:SetSize(options.width or 108, options.height or 56)
    root.clickthrough = true
    root.hidden = true

    local shadows = {}
    for offset = shadowSize, 1, -1 do
        local shadow = prettyui.NewComponent(ui.Rectangle, root)
        shadow.fill = true
        shadow.rgba = 0x00000030
        shadow.clickthrough = true
        shadows[offset] = shadow
    end

    -- Keep the pointer's shadow behind the panel, including on top/left edges.
    local pointerShadow = prettyui.NewComponent(ui.Canvas, root)
    pointerShadow.clickthrough = true

    local panel = prettyui.NewComponent(ui.Layer, root)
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
    local paddingX, paddingY = options.paddingX or 0, options.paddingY or 0
    label:SetPos(paddingX, paddingY)
    label:SetSize(-paddingX * 2, -paddingY * 2, 1, 1)
    label.rgba = options.colour or 0xFFE3A3FF
    label.maxLines = options.maxLines or 0
    label.content = options.text or ""

    local pointer = prettyui.NewComponent(ui.Canvas, root)
    pointer.clickthrough = true

    local self = setmetatable({
        root = root, label = label, panel = panel, background = background,
        border = border, shadows = shadows, pointer = pointer, pointerShadow = pointerShadow,
        pointerHeight = pointerHeight, backgroundColour = backgroundColour,
    }, OutcropTextBox)
    self:SetPointerSide(options.pointerSide or "bottom")
    return self
end

function OutcropTextBox:SetPointerSide(side)
    assert(side == "top" or side == "right" or side == "bottom" or side == "left", "Invalid outcrop side")
    if self.pointerSide == side then return end
    if self.pointerSide ~= nil then
        self.pointer:Clear()
        self.pointerShadow:Clear()
    end
    self.pointerSide = side

    local height, pointer = self.pointerHeight, self.pointer
    local horizontal = side == "left" or side == "right"
    local x, y = side == "left" and height or 0, side == "top" and height or 0
    local widthInset = shadowSize + (horizontal and height or 0)
    local heightInset = shadowSize + (horizontal and 0 or height)
    self.panel:SetPos(x, y)
    self.panel:SetSize(-widthInset, -heightInset, 1, 1)
    for offset, shadow in ipairs(self.shadows) do
        shadow:SetPos(x + offset, y + offset)
        shadow:SetSize(-widthInset, -heightInset, 1, 1)
    end

    -- Rotate the downward triangle and its inset fill into the selected edge.
    local function transform(px, py)
        if side == "top" then return px, height - py end
        if side == "left" then return height - py, px end
        if side == "right" then return py, px end
        return px, py
    end
    local function triangle(canvas, inset, offset, colour)
        local ax, ay = transform(inset, 0)
        local bx, by = transform(height * 2 - inset, 0)
        local cx, cy = transform(height, height - inset)
        canvas:AddTriangle(ax + offset, ay + offset, bx + offset, by + offset,
            cx + offset, cy + offset, colour)
    end
    for _, canvas in ipairs({ pointer, self.pointerShadow }) do
        if horizontal then
            canvas:SetSize(height + shadowSize + 1, height * 2 + shadowSize)
            canvas:SetPos(side == "left" and 1 or -height - shadowSize - 1,
                -height - shadowSize / 2, side == "left" and 0 or 1, 0.5)
        else
            canvas:SetSize(height * 2 + shadowSize, height + shadowSize + 1)
            canvas:SetPos(-height - shadowSize / 2,
                side == "top" and 1 or -height - shadowSize - 1, 0.5, side == "top" and 0 or 1)
        end
    end
    for offset = shadowSize, 1, -1 do
        triangle(self.pointerShadow, 0, offset, 0x00000030)
    end
    triangle(pointer, 0, 0, 0x897952FF)
    triangle(pointer, 2, 0, self.backgroundColour)
end

function OutcropTextBox:SetAlpha(alpha)
    if self.alpha == alpha then return end
    -- Layer opacity does not propagate to drawable children.
    self.label.alpha = alpha
    self.background.alpha = alpha
    self.border.alpha = alpha
    self.pointer.alpha = alpha
    self.pointerShadow.alpha = alpha
    for _, shadow in ipairs(self.shadows) do
        shadow.alpha = alpha * (0x30 / 255)
    end
    self.alpha = alpha
end

function OutcropTextBox:SetText(text)
    self.label.content = text
end

-- Centre the panel and pointer over an anchor, even when it has a different parent.
function OutcropTextBox:ShowAbove(anchor, text, gap)
    self:SetPointerSide("bottom")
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
