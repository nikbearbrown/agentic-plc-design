(* Lab 10: the same synthetic contract as station.st (labs/SPEC.md R1-R7),
   rebuilt around a pump "object". Not a field design.
   PumpStatus  = a custom data type  (Rockwell calls this a UDT).
   Pump        = a reusable block     (Rockwell calls this an AOI).
   Station keeps the exact inputs and outputs of station.st, so the same
   tests run against both. *)
TYPE
  PumpStatus : STRUCT
    auto_mode : BOOL;
    seal_fail : BOOL;
    overtemp  : BOOL;
  END_STRUCT;
END_TYPE

FUNCTION PumpAvailable : BOOL
VAR_INPUT
  status : PumpStatus;
END_VAR
PumpAvailable := status.auto_mode AND NOT status.seal_fail AND NOT status.overtemp;
END_FUNCTION

FUNCTION_BLOCK Pump
VAR_INPUT
  status : PumpStatus;
  run_request : BOOL;
END_VAR
VAR_OUTPUT
  available, run : BOOL;
END_VAR
available := PumpAvailable(status);
run := run_request AND available;
END_FUNCTION_BLOCK

FUNCTION_BLOCK Station
VAR_INPUT
  fs1_off, fs2_lead, fs3_lag, fs4_high : BOOL;
  p1_auto, p2_auto : BOOL;
  p1_seal_fail, p2_seal_fail, p1_overtemp, p2_overtemp : BOOL;
END_VAR
VAR_OUTPUT
  p1_run, p2_run, high_alarm, invalid_alarm, no_pump_alarm : BOOL;
  lead : INT := 1;
  demand, lag_latched : BOOL;
END_VAR
VAR
  p1, p2 : PumpStatus;
  pump1, pump2 : Pump;
  any_available, previous_demand : BOOL;
  delay : TON;
END_VAR
(* Field wiring is ten loose bits. Gather them into two pump records once. *)
p1.auto_mode := p1_auto;  p1.seal_fail := p1_seal_fail;  p1.overtemp := p1_overtemp;
p2.auto_mode := p2_auto;  p2.seal_fail := p2_seal_fail;  p2.overtemp := p2_overtemp;
any_available := PumpAvailable(p1) OR PumpAvailable(p2);

high_alarm := fs4_high;
invalid_alarm := (fs4_high AND NOT fs3_lag) OR
                 (fs3_lag AND NOT fs2_lead) OR
                 (fs2_lead AND NOT fs1_off);
previous_demand := demand;
IF invalid_alarm OR NOT fs1_off THEN
  demand := FALSE;
ELSIF fs2_lead THEN
  demand := TRUE;
END_IF;
(* Only a valid drained cycle alternates; invalid sensors do not count. *)
IF previous_demand AND NOT demand AND NOT invalid_alarm THEN
  IF lead = 1 THEN lead := 2; ELSE lead := 1; END_IF;
END_IF;
delay(IN := demand AND fs3_lag AND any_available, PT := T#5s);
IF NOT demand THEN
  lag_latched := FALSE;
ELSIF delay.Q THEN
  lag_latched := TRUE;
END_IF;
no_pump_alarm := demand AND NOT any_available;

(* One block, two instances. Each pump is asked to run when it is the lead,
   when the other pump cannot run, or when the lag pump has been called. *)
pump1(status := p1,
      run_request := demand AND (lead = 1 OR NOT PumpAvailable(p2) OR lag_latched));
pump2(status := p2,
      run_request := demand AND (lead = 2 OR NOT PumpAvailable(p1) OR lag_latched));
p1_run := pump1.run;
p2_run := pump2.run;
END_FUNCTION_BLOCK
