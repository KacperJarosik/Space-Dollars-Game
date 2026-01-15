extends Node

func format_number(value: float) -> String:
	var suffixes = ["", "k", "M", "B", "T", "Qa", "Qi", "Sx", "Sp", "Oc", "No", "Dc"]
	var suffix_index = 0
	while value >= 1000.0 and suffix_index < suffixes.size() - 1:
		value /= 1000.0
		suffix_index += 1

	if suffix_index == 0:
		return str(snapped(value, 0.1))

	return str(snapped(value, 0.01)) + suffixes[suffix_index]
	
func format_secounds(seconds: float) -> String:
	var total := int(ceil(seconds))
	var h := total / 3600
	var m := (total % 3600) / 60
	var s := total % 60
	
	return "%02d:%02d:%02d" % [h, m, s]
