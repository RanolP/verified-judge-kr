import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2009-04-23 선고 2008두4534 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-04-23_2008두4534.md` (sha256 `47fcd889a21d2e91…`).
문장 대장: `docs/metro13/ledger/2008두4534.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2008Du4534

namespace I1

/-!
## 쟁점 2008두4534-1 — 보정용

법원의 결론: 중과하지 않는다
[s25] 원문: "위와 같은 행위가 법인의 설립에 해당함을 전제로 한 피고의 이 사건 부과처분이 위법하다고 판단한 것은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 지방세법(2006. 12. 30. 법률 제8147호로 개정되기 전의 것) 제138조 제1항 제1호" -/
  f1 : w.lawBefore = some 8147
  /-- [m4] 원문: "구 지방세법 시행령(2008. 2. 29. 대통령령 제20708호로 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 20708
  /-- [s28] 원문: "제3호의 법인 설립의 해석·적용에 관한 법리오해 등의 위법이 없다" -/
  f3 : w.basis = .metroCorp
  /-- [s23] 원문: "대도시내 등록세 등의 중과를 면할 목적으로" -/
  f4 : w.tax = .registration
  /-- [s25] 원문: "원고의 주식 전부를 2006. 7. 10. 인수하여 상호·본점 소재지·목적사업 및 임원들을 전부 변경하였다고 하더라도" -/
  f5 : w.eventKind = .takeover
  /-- [s25] 원문: "원고의 주식 전부를 2006. 7. 10. 인수하여" -/
  f6 : w.eventDate = some 20060710
  /-- [s25] 원문: "휴면회사로서 해산간주되었다가 2006. 6. 26. 회사계속등기를 하였지만" -/
  f7 : w.dormantGround = some .continuedWithin1y

theorem holding (w : World) (hf : Findings w) : ¬ Heavy w := by
  apply not_heavy_of_not_trigger w hf.f3
  simp only [TriggerMet, hf.f5]
  intro ⟨hd, _⟩
  rcases hd with ⟨_, ht⟩ | ⟨hl, _⟩
  · rw [hf.f4] at ht
    cases ht
  · simp [lawHas, hf.f1] at hl

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8147
    decreeBefore := some 20708
    eventKind := .takeover
    eventDate := some 20060710
    dormantGround := some .continuedWithin1y }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2008Du4534
