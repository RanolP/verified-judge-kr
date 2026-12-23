import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2006-05-11 선고 2005도8364 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2006-05-11_2005도8364.md` (sha256 `73e11e1530c0d9f5…`).
문장 대장: `docs/wage36/ledger/2005도8364.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2005Do8364

namespace I2

/-!
## 쟁점 2005도8364-2 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s30] 원문: "이 사건 공소는 그로부터 3년이 지나 제기되어 공소시효가 완성된 때에 해당하므로, 형사소송법 제326조 제3호에 의하여 면소를 선고한다"

**미증명** (rule_gap): 법원의 결론은 면소다. 피고인 사업장에서의 퇴직(2000. 3. 4.경)으로 2000. 3. 18.경 성립한 죄의 공소시효(3년)가 공소제기(2003. 11. 26.) 전에 완성되었다는 것인데, 규칙에는 공소시효가 없다(rules_notes '옮기지 않은 것'). 공소제기일과 공소시효 기간을 옮길 어휘도 없다. 그 전제가 된 판단, 곧 공소외 1이 (업체명 생략)건설로 옮긴 뒤(공소사실이 지급사유로 삼은 2002. 7. 11. 퇴직 당시)에는 피고인이 사용자가 아니라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa
  /-- [s17] 원문: "제2크레인을 배차받아 운전기사로 종사하다가 2002. 7. 11.경 퇴직한 사실" -/
  f2 : w.endKind = some .retire
  /-- [s17] 원문: "제2크레인을 배차받아 운전기사로 종사하다가 2002. 7. 11.경 퇴직한 사실" -/
  f3 : w.endDate = some 20020711

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "피고인을 제2크레인의 영업에 대하여 사업주 또는 사업경영담당자라고 할 수는 없다" -/
  a1 : w.role ≠ some .owner
  /-- [s18] 원문: "피고인을 제2크레인의 영업에 대하여 사업주 또는 사업경영담당자라고 할 수는 없다" -/
  a2 : ¬ BusinessManager w
  /-- [s19] 원문: "근로조건의 결정 또는 업무상의 명령이나 지휘감독을 하는 등의 사항에 대하여 일정한 권한과 책임을 부여받았다는 점을 인정할 만한 증거도 없을 뿐만 아니라" -/
  a3 : ¬ w.actsForOwner

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Employer w := by
  intro h
  rcases h with h | h | h
  · exact ha.a1 h
  · exact ha.a2 h
  · exact ha.a3 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    endDate := some 20020711 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base, BusinessManager]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C2005Do8364
