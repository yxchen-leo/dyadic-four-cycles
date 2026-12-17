import OpenAICrossing
import OAI.NumberTheory.Transcendence.Tensor.Robust.Final
import OAI.NumberTheory.Transcendence.Tensor.Tropical.Crossing
import OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Crossing
import OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Kirsz

open OAI.NumberTheory.Transcendence.Tensor
open OAI.NumberTheory.Transcendence.Tensor.WireGeometry
namespace CycleComparison

theorem openai_robust : RobustPrice := by
  have block := @Tropical.assemblyStepBlock PriceGeometry.assemblyStep
    MetricResults.assemblyStep openai_noCrossing
  exact @RobustPrice.assemblyStep block

#print axioms openai_robust
end CycleComparison
