import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2013-06-28 선고 2011두18557 (양도소득세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-06-28_2011두18557.md` (sha256 `4a0b6dd12447de7d…`).
문장 대장: `docs/pit94/ledger/2011두18557.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C2011Du18557

namespace I1

/-!
## 쟁점 2011두18557-1 — 보정용

법원의 결론: 그 과세는 위법하다
[s27] 원문: "피고들의 이 사건 각 양도소득세 부과처분은 더 나아가 살펴볼 필요 없이 위법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "내국법인으로서 비상장법인인 주식회사 인터파크지마켓" -/
  f1 : w.issuerDomestic = some true
  /-- [s13] 원문: "내국법인으로서 비상장법인인 주식회사 인터파크지마켓" -/
  f2 : w.listing = some .unlisted

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "원고들은 이 사건 주식예탁증서가 아니라 그 발행의 기초가 된 이 사건 주식을 해외 예탁기관인 미국 씨티은행에 양도하였다고 보는 것이 타당하다" -/
  a1 : w.asset = some .shares

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ForeignShareCharge w := by
  intro ⟨_, h⟩
  rcases h with h | h
  · simp [hf.f1] at h
  · simp [hf.f2] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    issuerDomestic := some true
    listing := some .unlisted
    asset := some .shares }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.CapitalAsset.Cases.C2011Du18557
