# react-ui

<img src="media/clip.webp" width="100%">

search bar with filters and a toggle u can click or drag, made in React Luau. the animations run on bindings so nothing re-renders while it moves.

[full video](https://youtu.be/08MPKua-I3Y)

### click or drag

```lua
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
```

### my spring hook

fixed steps so it feels the same at any fps, and it disconnects when it stops moving.

```lua
s.conn = RunService.RenderStepped:Connect(function(dt)
	s.acc += math.min(dt, 0.1)
	while s.acc >= STEP do
		s.acc -= STEP
		local accel = omega * omega * (s.goal - s.x) - 2 * zeta * omega * s.v
		s.v += accel * STEP
		s.x += s.v * STEP
	end
	local arrive = s.arrive
	if arrive and math.abs(s.goal - s.x) < ARRIVE_DISTANCE then
		s.arrive = nil
		arrive()
	end
	if math.abs(s.goal - s.x) < EPSILON and math.abs(s.v) < EPSILON then
		s.x, s.v = s.goal, 0
		stop()
	end
	setBinding(s.x)
end)
```

the full source is private, here are only some parts so u can see how i write it. all rights reserved.
