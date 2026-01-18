extends Area3D
class_name TraumaCauser


@export var trauma_amount := 0.1
@export var trauma_reduction_rate := 1.0


func cause_trauma(amount: float = trauma_amount, reduction_rate: float = trauma_reduction_rate):
	var trauma_areas := get_overlapping_areas()
	for area in trauma_areas:
		if area.has_method("add_trauma"):
			area.trauma_reduction_rate = reduction_rate
			area.set_process(true)
			area.add_trauma(amount)
