import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2025-03-13 선고 2024두45788 (건강보험약제선별급여적용고시취소청구[약제를 요양급여대상에서 선별급여대상으로 변경한 것과 관련하여 실체적 내지 절차적 하자 등을 이유로 고시의 취소를 구하는 사건])

원문: precedent-kr `일반행정/대법원/대법원_2025-03-13_2024두45788.md` (sha256 `d16d8fd2b60fcf73…`).
문장 대장: `docs/admproc21/ledger/2024두45788.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2024Du45788

namespace I1

/-!
## 쟁점 2024두45788-1 — hold-out(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 어기지 않았다
[s41] 원문: "이 사건 고시에 절차적 하자가 없다고 본 원심판단은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "이 사건과 같이 ‘고시’의 방법으로 불특정 다수인을 상대로 의무를 부과하거나 권익을 제한하는 처분" -/
  f1 : w.act = .generalNotice
  /-- [s15] 원문: "피고는 2020. 8. 26. 보건복지부고시 제2020-183호로" -/
  f2 : w.dispDate = 20200826
  /-- [s33] 원문: "이 사건 고시에 따라 권익을 제한받는 자들은 이러한 과정을 통해 충분히 자신의 의견을 개진할 기회를 보장받았으므로" -/
  f3 : w.opinionChance = true

theorem holding (w : World) (hf : Findings w) : ¬ NoticeUnlawful w ∧ ¬ OpinionUnlawful w := by
  have h : ¬ Adverse w := by simp [Adverse, hf.f1]
  have byNotice : ¬ NoticeUnlawful w ∧ ¬ OpinionUnlawful w :=
    ⟨not_notice_of_not_adverse w h, not_opinion_of_not_adverse w h⟩
  have byChance : ¬ OpinionUnlawful w := not_opinion_of_given w hf.f3
  exact ⟨byNotice.1, byChance⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .generalNotice
    dispDate := 20200826
    opinionChance := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2024Du45788
