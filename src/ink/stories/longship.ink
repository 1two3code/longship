INCLUDE ../definitions/longship_defs.ink

-> next_heir
=== next_heir ===
  Select your heir.
  * Choice 1 [{get_heir_name(0)}]
    {select_heir(0)}
    -> start_run
  * Choice 2 [{get_heir_name(1)}]
    {select_heir(1)}
    -> start_run


=== start_run ===
  Run officially started with {heir_name} # comments dont show
  # <audio> start.ogg
  # btw comments dont show
  -> END
