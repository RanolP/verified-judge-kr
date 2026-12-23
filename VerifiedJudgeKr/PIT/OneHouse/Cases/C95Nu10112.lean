import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1996-04-09 선고 95누10112 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-04-09_95누10112.md` (sha256 `7d1543d7450619f7…`).
문장 대장: `docs/pit_onehouse/ledger/95누10112.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C95Nu10112

namespace I1

/-!
## 쟁점 95누10112-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "이 사건 주택양도가 비과세대상에 해당한다고 한 원심판결에는 1세대1주택에 관한 법리를 오해한 위법이 있다"

**미증명** (no_facts): 법원은 부득이한 사유(구 시행령 제15조 제1항 제3호, 구 시행규칙 제6조 제4항)가 없다는 것만 판단하고 원심을 파기환송했다. 본문 요건 불충족(¬ OneHouse)을 보이려면 보유·거주기간 미달이 필요한데, 판결문에 주택의 취득일, 양도일, 거주기간을 말하는 문장이 없다. 기간 제한의 단서에 해당하지 않는다는 부분(¬ Excused)만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제1항 제3호" -/
  f2 : w.decreeBefore = some 14467
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none
  /-- [s8] 원문: "그 후 이 사건 주택신축공사에 착공하여 이를 취득한 것이므로" -/
  f4 : w.selfBuilt = true
  /-- [s9] 원문: "이 사건 주택양도가" -/
  f5 : w.subject = .house

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이러한 경우까지 위 규정에 의한 부득이한 사유가 있다고 할 수는 없다 할 것이다" -/
  a1 : ¬ w.unavoidable

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Excused w := by
  simp [Excused, On, Off, hf.f2, hf.f3, ha.a1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    selfBuilt := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C95Nu10112
