import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2005-04-15 선고 2005도157 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2005-04-15_2005도157.md` (sha256 `c080ff8e56d3b02f…`).
문장 대장: `docs/wage36/ledger/2005도157.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2005Do157

namespace I1

/-!
## 쟁점 2005도157-1 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s12] 원문: "피고인에게 근로기준법 제36조 위반의 책임을 물을 수 없다 할 것이다"

**미증명** (no_facts): 책임조각(Excused)에는 사용자가 모든 성의와 노력을 다했다는 판단(bestEfforts)도 있어야 한다. 판결문은 노력에 해당하는 사실(미납 입주자 176명을 상대로 한 민사소송, 관리비를 징수하지 못한 뒤에도 5개월간 임금 지급)을 인정했으나(s11), '성의와 노력을 다했다'는 판단을 말하는 구절은 없고 '적법행위를 기대할 수 없었던 불가피한 사정이 있었다'고만 했다(s12). 노력에 관한 개별 사실은 World의 어휘로 옮길 수 없고 그 사실에서 bestEfforts를 끌어내는 규칙도 없다. 불가피한 사정 판단만 전제로 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa
  /-- [s11] 원문: "피고인이 2002. 12. 27.경 운영위원회의 대표가 된 사실" -/
  f2 : w.role = some .corpRep
  /-- [s12] 원문: "이 사건 근로자들의 퇴직 후 14일 이내에" -/
  f3 : w.endKind = some .retire
  /-- [s11] 원문: "운영위원회 직원들의 임금을 계속 지급하여 온 사실" -/
  f4 : w.ownStaff = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.repExcluded = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "적법행위를 기대할 수 없었던 불가피한 사정이 있었다 할 것이므로" -/
  a1 : w.impossible

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Employer w ∧ Terminated w ∧ w.impossible := by
  refine ⟨Or.inr (Or.inl (Or.inl ⟨hf.f2, by simp [hf.f5], Or.inl hf.f4⟩)), ?_, ha.a1⟩
  simp [Terminated, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpRep
    endKind := some .retire
    impossible := True
    ownStaff := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2005Do157
