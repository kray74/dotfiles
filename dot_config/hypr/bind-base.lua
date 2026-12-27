local M = {}

M.mainMod = "super"

-- Returns previous workspace or nil if it does not exist.
-- If a special workspace is active, returns the active non-special workspace
---@return HL.Workspace|nil
---@nodiscard
function M.get_previous_workspace()
	local active = hl.get_active_workspace()
	if hl.get_active_special_workspace() then
		return active
	end

	local previous = hl.get_workspace("e-1")
	if previous and active and previous.id < active.id then
		return previous
	end

	return nil
end

-- Returns next workspace or nil if it does not exist.
-- If a special workspace is active, returns the active non-special workspace
---@return HL.Workspace|nil
---@nodiscard
function M.get_next_workspace()
	local active = hl.get_active_workspace()
	if hl.get_active_special_workspace() then
		return active
	end

	local next = hl.get_workspace("e+1")
	if next and active and next.id > active.id then
		return next
	end

	return nil
end

---@class MoveToWorkspaceOptions
---@field follow boolean focus target workspace

-- Moves the active window to the previous workspace.
-- The window from the special workspace will be moved to an active non-special workspace
-- Target workspace will be focused unless follow=false is specified
---@param options MoveToWorkspaceOptions?
function M.move_window_to_previous_workspace(options)
	local follow = true
	if options then
		follow = options.follow
	end

	local previous = M.get_previous_workspace()
	if previous then
		hl.dispatch(hl.dsp.window.move({ out_of_group = true }))
		hl.dispatch(hl.dsp.window.move({ workspace = previous, follow = follow }))
	end
end

-- Moves the active window to the next workspace,
-- or to a new workspace if the currently active workspace is the last one.
-- The window from the special workspace will be moved to an active non-special workspace
-- Target workspace will be focused unless follow=false is specified
---@param options MoveToWorkspaceOptions?
function M.move_window_to_next_workspace(options)
	local follow = true
	if options then
		follow = options.follow
	end

	local next = M.get_next_workspace()
	if next then
		hl.dispatch(hl.dsp.window.move({ out_of_group = true }))
		hl.dispatch(hl.dsp.window.move({ workspace = next, follow = follow }))
	elseif not follow then
		hl.dispatch(hl.dsp.window.move({ out_of_group = true }))
		hl.dispatch(hl.dsp.window.move({ workspace = "r+1", follow = false }))
	elseif hl.get_active_workspace().windows > 1 then
		-- Do not move the only window from the last workspace if follow=true
		-- because new workspace will be focused and the old one - removed
		hl.dispatch(hl.dsp.window.move({ out_of_group = true }))
		hl.dispatch(hl.dsp.window.move({ workspace = "r+1" }))
	end
end

---@class MoveToSpecialWorkspaceOptions
---@field workspace string? workspace name without "special:" prefix (default="magic")
---@field follow boolean? focus target workspace (default=true)

-- Moves the active window to the named special workspace
---@param options MoveToSpecialWorkspaceOptions?
function M.move_window_to_special_workspace(options)
	if options == nil then
		options = {}
	end
	if options.workspace == nil then
		options.workspace = "magic"
	end
	if options.follow == nil then
		options.follow = true
	end

	hl.dispatch(hl.dsp.window.move({ out_of_group = true }))
	hl.dispatch(hl.dsp.window.move({ workspace = "special:" .. options.workspace, follow = options.follow }))
end

-- Switches to the previous workspace.
-- Like "e-1" but without wrapping around
function PrevWorkspace()
	local previous = M.get_previous_workspace()
	if previous then
		hl.dispatch(hl.dsp.focus({ workspace = previous }))
	else
		-- close special workspace
		hl.dispatch(hl.dsp.focus({ workspace = hl.get_active_workspace() }))
	end
end

-- Switches to the next workspace,
-- or create a new one if the currently active workspace is the last one, then switch to it.
-- Does not create a new workspace if the active one is empty.
function NextWorkspace()
	local next = M.get_next_workspace()
	if next then
		hl.dispatch(hl.dsp.focus({ workspace = next }))
	elseif not hl.get_active_workspace().is_empty then
		hl.dispatch(hl.dsp.focus({ workspace = "r+1" }))
	else
		-- close special workspace
		hl.dispatch(hl.dsp.focus({ workspace = hl.get_active_workspace() }))
	end
end

return M
