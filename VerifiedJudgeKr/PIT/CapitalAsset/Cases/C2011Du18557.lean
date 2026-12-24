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

**미증명** (rule_gap): 결론은 양도 대상이 주식예탁증서가 아니라 국내 비상장주식이라 국외자산을 전제로 한 처분이 위법하다는 것이다. 주식예탁증서가 국외자산 과세대상인지는 법원이 판단하지 않았고(s28) 규칙에도 없다. 그래서 ¬ ForeignShareCharge는 발행법인 사실만으로 닫혀 법원의 판단(a1)을 쓰지 않는 공허한 목표다. 국내 비상장주식 조항에 든다는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "내국법인으로서 비상장법인인 주식회사 인터파크지마켓" -/
  f1 : w.issuerDomestic = some true
  /-- [s13] 원문: "내국법인으로서 비상장법인인 주식회사 인터파크지마켓" -/
  f2 : w.listing = some .unlisted
  /-- [m1] 원문: "구 소득세법(2006. 12. 30. 법률 제8144호로 개정되기 전의 것) 제94조 제1항 제3호" -/
  f3 : w.lawBefore = some 8144

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "원고들은 이 사건 주식예탁증서가 아니라 그 발행의 기초가 된 이 사건 주식을 해외 예탁기관인 미국 씨티은행에 양도하였다고 보는 것이 타당하다" -/
  a1 : w.asset = some .shares

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : UnlistedShareCharge w := by
  exact ⟨hf.f2, Or.inl ⟨ha.a1, Or.inr ⟨8144, hf.f3, by omega⟩⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    issuerDomestic := some true
    listing := some .unlisted
    asset := some .shares
    lawBefore := some 8144 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.CapitalAsset.Cases.C2011Du18557
