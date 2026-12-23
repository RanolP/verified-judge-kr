import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1996-11-22 선고 96누11440 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-11-22_96누11440.md` (sha256 `d3a005d3c31ebd25…`).
문장 대장: `docs/pit_onehouse/ledger/96누11440.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C96Nu11440

namespace I1

/-!
## 쟁점 96누11440-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s21] 원문: "이 사건 아파트의 양도는 비과세대상인 '1세대 1주택'의 양도에 해당하지 아니한다"

**미증명** (no_facts): 본문 요건 불충족(¬ PeriodOk w)을 증명하려면 3년 거주도 5년 보유도 아님을 보여야 하는데, 판결문에 취득일·양도일(보유기간)과 취득 경위(재건축 통산 여부)를 말하는 구절이 없다. 거주기간이 '2년 남짓'이라는 구절과 부득이한 사유가 아니라는 판단만 있다. 양도일 표기가 없다는 것(w.transfer = none)만으로 RefDate가 거짓이 되어 ¬ PeriodOk가 형식상 증명되지만, 사실의 부재에 기댄 공허한 증명이어서 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m3] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제1항" -/
  f2 : w.decreeBefore = some 14467
  /-- [s19] 원문: "자신의 소유로서 거주기간이 2년 남짓 된 이 사건 아파트를" -/
  f3 : w.subject = .house
  /-- [s19] 원문: "이 사건 아파트를" -/
  f4 : w.apartment = true
  /-- [s19] 원문: "거주기간이 2년 남짓 된" -/
  f5 : ∃ r, w.resMonths = some r ∧ 24 ≤ r ∧ r < 36
  /-- [s19] 원문: "이혼을 하게 되어 위자료를 지급하기 위한 방법으로 자신의 소유로서 거주기간이 2년 남짓 된 이 사건 아파트를 위" -/
  f6 : w.expropriated = false
  /-- [s19] 원문: "이 사건 아파트를" -/
  f7 : w.detached = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "'취학, 질병의 요양, 근무 또는 사업상의 형편으로 세대 전원이 다른 시·읍·면으로 퇴거하는 경우'에 해당하지 아니함이 명백하고" -/
  a1 : ¬ w.unavoidable

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Excused w := by
  cases ht : w.transfer <;> simp [Excused, On, Off, hf.f2, hf.f6, hf.f7, ht, ha.a1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    apartment := true
    resMonths := some 24 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C96Nu11440
