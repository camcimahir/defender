class_name Random extends Object


static func random_vector2(max_x: float, max_y: float) -> Vector2:
	var random_x = randf_range(-max_x, max_x)
	var random_y = randf_range(-max_y, max_y)
	return Vector2(random_x, random_y)


static func random_vector3(max_x: float, max_y: float, max_z: float) -> Vector3:
	var random_x = randf_range(-max_x, max_x)
	var random_y = randf_range(-max_y, max_y)
	var random_z = randf_range(-max_z, max_y)
	return Vector3(random_x, random_y, random_z)


static func random_euler_angle() -> float:
	var random_angle = randf_range(0, 360)
	return random_angle
