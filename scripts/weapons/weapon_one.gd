class_name WeaponOne extends Node2D

var ProjectileScene : PackedScene
var Owner : Node2D

func _ready() -> void: 
	# TODO: allow the weapon to change amunition
	self.ProjectileScene = preload("res://scenes/weapons/proyectiles/projectile_one.tscn") 

func _shoot(direction : Vector2) -> void:
	var projectile = self.ProjectileScene.instantiate()

	projectile.global_position = self.Owner.global_position
	projectile.Owner = self.Owner

	get_tree().root.add_child(projectile)

	projectile.HurtboxComp.Owner = self.Owner
	projectile.ConstantVelocityComp.Speed = 50
	projectile.ConstantVelocityComp.Direction = direction

func _shoot_charged(direction : Vector2, charge_ratio : float) -> void:
	var projectile = self.ProjectileScene.instantiate()

	projectile.global_position = self.Owner.global_position
	projectile.Owner = self.Owner

	get_tree().root.add_child(projectile)

	projectile.HurtboxComp.Owner = self.Owner
	projectile.HurtboxComp.Damage = int(50 * charge_ratio)
	projectile.ConstantVelocityComp.Speed = 50 + 200 * charge_ratio
	projectile.ConstantVelocityComp.Direction = direction
	projectile.IsCharged = true
	projectile.KnockbackForce = 300 * charge_ratio
	# Scale the whole projectile node so visual and collision grow together
	var s = 1.0 + 3.0 * charge_ratio
	projectile.scale = Vector2(s, s)
