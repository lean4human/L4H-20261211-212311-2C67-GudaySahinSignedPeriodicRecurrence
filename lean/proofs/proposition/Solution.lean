-- trureturing-ref: 7e8f550901d25e17307f7c53ee7955b5c77a4646
import Target
import D5.S1.Recurrence.Periodic.GudaySahinConjectureOne

/-- Trureturing's period-four, order-five witness refutes the full real conjecture.
For every sign assignment, the recurrence fails at arbitrarily large indices. -/
theorem wishpool_disproof : ¬ wishpool_target_prop :=
  GudaySahinConjectureOne.result
