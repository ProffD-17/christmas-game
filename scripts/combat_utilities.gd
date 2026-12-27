# apply knockback to an object from another object
static func apply_knockback(hit, hitter):
	# get knockback direction
	var hit_position = hit.global_position
	var hitter_position = hitter.global_position
	if hit_position.x > hitter_position.x:
		print("hit right")
		# move to right
		hit.velocity.x = GameManager.KNOCKBACK_SRENGTH_X
		print("Velocity after " + str(hit) + " hit right: " + str(hit.velocity.x))
	else: # this means if you hit the top you will be hit left
		# move to left
		hit.velocity.x = - GameManager.KNOCKBACK_SRENGTH_X
	# apply vertical knockback
	hit.velocity.y = GameManager.KNOCKBACK_STRENGTH_Y
	
	# update just hit status if hit has one
	if hit.get("just_hit") != null:
		hit.just_hit = true


# TODO: figure out why slime doesnt take x knockback
# add bool to track if current punch has delt damage
# add invincibility frames to player when hit
