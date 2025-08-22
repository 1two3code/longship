INCLUDE ../definitions/longship_defs.ink

-> next_heir
=== next_heir ===
  Select your heir.
  * [{get_heir_name(0)}]
    {select_heir(0)}
    -> start_run
  * [{get_heir_name(1)}]
    {select_heir(1)}
    -> start_run


=== start_run ===
  Run officially started with {heir_name}
  -> END
