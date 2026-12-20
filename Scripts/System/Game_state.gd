extends Node
 # just keeps the money intact while levels change
var money: int = 0
var money_at_level_start: int = 0

func start_level() -> void:
	money_at_level_start = money

func restore_level_start() -> void:
	money = money_at_level_start

func new_game() -> void:
	money = 0
	money_at_level_start = 0
