import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2014-01-23 선고 2013도13804 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2014-01-23_2013도13804.md` (sha256 `e3ec195d8c09bd99…`).
문장 대장: `docs/badcheck2/ledger/2013도13804.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2013Do13804

namespace I1

/-!
## 쟁점 2013도13804-1 — 검증용(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s12] 원문: "제4조 위반죄의 주체가 될 수 없다고 할 것이다"

**미증명** (no_facts): 피고인이 발행명의인이나 그 대표자가 아닌 것은 나오지만, 발행명의인 쪽과 공모하지 않았다는 구절이 없다. 규칙은 공모한 사람도 주체로 보고, 대법원도 거짓 신고를 했다는 "사정만으로는" 주체가 될 수 없다고 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표 단속법 제4조" -/
  f1 : w.charge = .falseReport
  /-- [s11] 원문: "소외 1 주식회사의 대표이사는 피고인이 아니라 소외 2이었던 사실" -/
  f2 : w.reporter = some .borrower ∨ w.reporter = some .other
  /-- [s12] 원문: "금융기관에 이 사건 당좌수표에 관하여 거짓 신고를 하였다는 사정" -/
  f3 : w.reportedToBank = some true
  /-- [s11] 원문: "변조되었다는 취지의 거짓 신고를 하면서" -/
  f4 : w.reportFalse = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ (w.reporter = some .drawer ∨ w.reporter = some .drawerCorpRep) := by
  rcases hf.f2 with h | h <;> simp [h]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .falseReport
    reporter := some .borrower
    reportedToBank := some true
    reportFalse := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2013Do13804
