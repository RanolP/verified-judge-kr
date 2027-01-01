import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2013-06-28 선고 2011두18557 (양도소득세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-06-28_2011두18557.md` (sha256 `4a0b6dd12447de7d…`).
문장 대장: `docs/pit104/ledger/2011두18557.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2011Du18557

namespace I1

/-!
## 쟁점 2011두18557-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s27] 원문: "국외자산인 이 사건 주식예탁증서를 양도하였음을 전제로 한 피고들의 이 사건 각 양도소득세 부과처분은 더 나아가 살펴볼 필요 없이 위법하다"

이 판결이 스스로 세운 법리로 증명함: depositary_receipt
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "국외자산인 이 사건 주식예탁증서를 해외 인수단에 양도한 것으로 보고 소득세법 제118조의5 제1항 제3호에 따른 세율인 100분의 20을 적용하여 2009. 3.경부터 2009. 7.경까지 사이에 원고들에게 이 사건 양도소득세를 각 부과하였다" -/
  f1 : w.applied = .foreignAsset
  /-- [s22] 원문: "증권예탁결제원에 인도되어 해외 예탁기관인 미국 씨티은행 명의로 개설된 계좌에 예탁되었고" -/
  f2 : w.depositedAbroad = some true
  /-- [s23] 원문: "미국 씨티은행은 2006. 7. 6. 이 사건 주식을 원주로 하여 이 사건 주식예탁증서를 발행하여 해외 인수단에 인도하였다" -/
  f3 : w.drByDepositary = some true

theorem holding (w : World) (hf : Findings w) : ¬ Applies w := by
  rw [applies_foreignAsset hf.f1]
  exact fun h => h.2 ⟨hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .foreignAsset
    depositedAbroad := some true
    drByDepositary := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2011Du18557
