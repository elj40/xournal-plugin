-- Left Home Row Shortcuts Plugin for Xournal++

-- Register all Toolbar actions and initialize UI
function initUi()

	-- A = Pen
	app.registerUi({
		["menu"] = "HomeRow: Pen",
		["callback"] = "toolPen",
		["accelerator"] = "A"
	})

	-- S = Eraser
	app.registerUi({
		["menu"] = "HomeRow: Eraser",
		["callback"] = "toolEraser",
		["accelerator"] = "S"
	})

	-- D = Undo
	app.registerUi({
		["menu"] = "HomeRow: Undo",
		["callback"] = "undoAction",
		["accelerator"] = "D"
	})

	-- F = Redo
	app.registerUi({
		["menu"] = "HomeRow: Hand",
		["callback"] = "handAction",
		["accelerator"] = "F"
	})

end

-- === Callbacks ===

function toolPen()
	app.uiAction({["action"] = "ACTION_TOOL_PEN"})
end

function toolEraser()
	app.uiAction({["action"] = "ACTION_TOOL_ERASER"})
end

function undoAction()
	app.uiAction({["action"] = "ACTION_UNDO"})
end

function handAction()
	app.uiAction({["action"] = "ACTION_TOOL_HAND"})
end
