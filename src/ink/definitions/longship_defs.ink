

EXTERNAL x_get_heir_name(int heir_index)
EXTERNAL x_select_heir(int heir_index)
VAR heir_name = ""

=== function get_heir_name (heir_index) ===
  ~ return x_get_heir_name(heir_index)

=== function select_heir (heir_index) ===
  ~ x_select_heir(heir_index)
  ~ heir_name = get_heir_name(heir_index)
