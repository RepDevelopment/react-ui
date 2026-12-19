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
