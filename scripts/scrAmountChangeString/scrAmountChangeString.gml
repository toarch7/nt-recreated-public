function scrAmountChangeString(_amount) {
	gml_pragma("forceinline")
	return (_amount >= 0 ? $"+{_amount}" : string(_amount))
}