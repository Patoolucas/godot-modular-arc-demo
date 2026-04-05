class_name ProjectileOne extends Node2D

var ConstantVelocityComp : ConstantVelocityComponent
var HurtboxComp : HurtboxComponent
var Owner : Node2D

var IsCharged : bool = false
var KnockbackForce : float = 0.0

func _ready() -> void:
	self.ConstantVelocityComp = $constant_velocity_comp
	self.ConstantVelocityComp.Owner = self

	self.HurtboxComp = $hurtbox_comp
	self.HurtboxComp.on_hurt.connect(self._handle_on_hurt)


func _handle_on_hurt(to: Area2D, damage: int) -> void:
	if to is HitboxComponent:
		if self.Owner == to.Owner: # do not destroy projectile if it hits the player that shoot it
			return

		if IsCharged and KnockbackForce > 0 and to.Owner != null:
			var effect := KnockbackEffectComponent.new()
			effect.Owner = to.Owner
			effect.Force = KnockbackForce
			effect.Direction = self.Owner.position.direction_to(to.Owner.position)
			to.Owner.add_child(effect)

		self.queue_free()
