module

public import OpenAICrossing
public import OAI.NumberTheory.Transcendence.Tensor.Robust.Final
public import OAI.NumberTheory.Transcendence.Tensor.Tropical.Crossing
public import OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Crossing
public import OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Kirsz

@[expose] public section
open OAI.NumberTheory.Transcendence.Tensor
open OAI.NumberTheory.Transcendence.Tensor.WireGeometry
namespace CycleComparison

theorem openai_robust : RobustPrice := by
  have block := @Tropical.assemblyStepBlock PriceGeometry.assemblyStep
    MetricResults.assemblyStep openai_noCrossing
  exact @RobustPrice.assemblyStep block

#print axioms openai_robust
end CycleComparison
