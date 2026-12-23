import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1989-11-14 선고 89누4130 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-11-14_89누4130.md` (sha256 `704cdfbec56c89fd…`).
문장 대장: `docs/pit98/ledger/89누4130.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C89Nu4130

namespace I1

/-!
## 쟁점 89누4130-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s17] 원문: "그 양도시기를 위 소외 인의 등기접수일 1985.6.14.로 보고서 이 사건 부과처분이 5년의 소멸시효가 완성되지 아니하였다고 판단한 점에 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s10] 원문: "위 토지부분의 양도시기에 관하여" -/
  f3 : w.acquisition = false
  /-- [s9] 원문: "1973.5.1. 그와의 사이에 원고 전부승소의 경우에는 위 토지의 3할이나 그 토지에 해당한 금액의 3할을 보수금으로 약정" -/
  f4 : w.contract = some 19730501
  /-- [s10] 원문: "1973.5.1.약정을 원인으로 한 소유권이전등기절차를 이행하라는 위 소외인 승소판결이 확정되고 이에 따라 1985.6.14. 위 토지 중 3/10지분에 관하여 위 소외인 앞으로 소유권이전등기가 경료된 사실" -/
  f5 : w.regCause = some 19730501
  /-- [s10] 원문: "1985.6.14. 위 토지 중 3/10지분에 관하여 위 소외인 앞으로 소유권이전등기가 경료된 사실" -/
  f6 : w.reg = some 19850614
  /-- [s11] 원문: "그 등기접수일인 1985.6.14. 을 양도일로 보고" -/
  f7 : w.premise = some (.on 19850614)

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이 사건 토지부분의 양도는 그 대금을 청산한 날이 분명하지 아니한 경우라고 하여" -/
  a1 : w.payUnclear

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w := by
  have hn : NewAct w 19850614 := newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)
  have hl : Lacks1989 w 19850614 := Or.inr ⟨Or.inl ⟨hf.f3, by decide⟩, by simp [hf.f4]⟩
  exact (Timing.regCauseLate 19730501 19850614 hn hl (Or.inl ha.a1) hf.f5 hf.f6 (by decide)).lawful hf.f7 (by simp [Premise.Fits])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contract := some 19730501
    regCause := some 19730501
    reg := some 19850614
    premise := some (.on 19850614)
    payUnclear := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C89Nu4130
