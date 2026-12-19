[React.Event.DragContinue] = function(_rbx, inputPosition: Vector2)
	local dx = inputPosition.X - drag.current.startX
	if not drag.current.moved and math.abs(dx) < DRAG_THRESHOLD then
		return
	end
	drag.current.moved = true
	local nextProgress = math.clamp(drag.current.startProgress + dx / travel, 0, 1)
	progressSpring.snap(nextProgress)
	local side = nextProgress >= 0.5
	if side ~= drag.current.side then
		drag.current.side = side
		Sfx.play("tick", if side then 1.1 else 0.9)
	end
end,
[React.Event.DragEnd] = function()
	if drag.current.moved then
		commit(progressSpring.get() >= 0.5)
	else
		commit(not valueRef.current)
	end
end,
