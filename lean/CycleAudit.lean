module

public import RealCycleBound
public import CycleViaOpenAI
public import CycleEquivalence

@[expose] public section
/- The results must remain free of additional assumptions. -/

#check CycleComparison.cycle_iff
#check CycleComparison.cycle_lower_bound_via_openai
#print axioms CycleComparison.cycle_iff
#print axioms CycleComparison.cycle_lower_bound_via_openai
#check CycleComparison.Diamond.no_resolves
#check CycleComparison.Diamond.dyadic_rate
#check CycleComparison.Diamond.two_fifths
#print axioms CycleComparison.Diamond.no_resolves
#print axioms CycleComparison.Diamond.dyadic_rate
#print axioms CycleComparison.Diamond.two_fifths
#check CycleComparison.Diamond.real_rate
#print axioms CycleComparison.Diamond.real_rate
