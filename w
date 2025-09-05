--// Sirius ESP Library \\--
-- Settings, init, and utility functions stay the same

local Sirius = {}
Sirius.__index = Sirius

-- [ insert all your existing setup / utils here: services, worldToScreen, parseColor, createDrawing, etc. ]

-- EspObject Class
local EspObject = {}
EspObject.__index = EspObject

function EspObject:Render()
	local onScreen = self.onScreen or false
	local enabled = self.enabled or false
	local visible = self.drawings.visible
	local hidden = self.drawings.hidden
	local box3d = self.drawings.box3d
	local interface = self.interface
	local options = self.options
	local corners = self.corners

	-- === NEW BOX ESP ===
	visible.box.Visible = enabled and onScreen and options.box
	visible.boxOutline.Visible = visible.box.Visible and options.boxOutline

	if visible.box.Visible then
		local character = self.character
		local root = character and findFirstChild(character, "HumanoidRootPart")
		local head = character and findFirstChild(character, "Head")
		local humanoid = character and findFirstChildOfClass(character, "Humanoid")

		if root and head and humanoid and humanoid.Health > 0 then
			local rootPos, rootVis, rootZ = worldToScreen(root.Position)
			local headPos = select(1, worldToScreen(head.Position + Vector3.new(0, 1, 0)))
			local legPos = select(1, worldToScreen(root.Position - Vector3.new(0, 3, 0)))

			if rootVis then
				local boxHeight = headPos.Y - legPos.Y
				local boxWidth = 2000 / rootZ

				-- Main box
				visible.box.Size = Vector2.new(boxWidth, boxHeight)
				visible.box.Position = Vector2.new(rootPos.X - boxWidth/2, rootPos.Y - boxHeight/2)
				visible.box.Color = parseColor(self, options.boxColor[1])
				visible.box.Transparency = options.boxColor[2]

				-- Outline
				if visible.boxOutline then
					visible.boxOutline.Size = visible.box.Size
					visible.boxOutline.Position = visible.box.Position
					visible.boxOutline.Color = parseColor(self, options.boxOutlineColor[1], true)
					visible.boxOutline.Transparency = options.boxOutlineColor[2]
				end
			else
				visible.box.Visible = false
				visible.boxOutline.Visible = false
			end
		else
			visible.box.Visible = false
			visible.boxOutline.Visible = false
		end
	else
		visible.box.Visible = false
		visible.boxOutline.Visible = false
	end
	-- === END NEW BOX ESP ===

	-- === EVERYTHING ELSE UNTOUCHED ===
	-- health bar, health text, distance, weapon, tracer, name, offscreen arrows, chams, 3D box
	-- (your existing code continues here)
end

-- [ rest of the Sirius library setup, event connections, add/remove player, etc. stays the same ]

return Sirius
