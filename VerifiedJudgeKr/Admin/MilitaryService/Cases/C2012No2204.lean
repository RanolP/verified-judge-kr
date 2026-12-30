import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 수원지방법원 2012-10-11 선고 2012노2204 (병역법 위반)

원문: precedent-kr `형사/하급심/수원지방법원_2012-10-11_2012노2204.md` (sha256 `7e0890f0e24a4655…`).
문장 대장: `docs/mil88/ledger/2012노2204.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2012No2204

namespace I1

/-!
## 쟁점 2012노2204-1 — 검증용(사후 검증)

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s68] 원문: "피고인이 입영하지 못하게 된 것으로 봄이 상당한바, 피고인이 입영하지 아니한 데에는"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "공익근무요원소집 통지서를 수령하였다" -/
  f1 : w.service = some .social
  /-- [s33] 원문: "2011. 8. 4. 13:30경까지 논산시에 있는 육군훈련소로 입영하라는" -/
  f2 : w.enlistOn = some 20110804
  /-- [s38] 원문: "2011. 8. 8.(월요일) 오전에 위 병원에서 퇴원한 후 당일 10:49경 병무청으로 전화를 걸어 담당직원에게 위와 같은 사유로 입영을 하지 못하였으니 지금이라도 입영을 하게 해달라고 말하며 입영할 의사를 밝혔으나" -/
  f3 : w.offeredOn = some 20110808
  /-- [s39] 원문: "고발할 것임을 안내하였을 뿐 다른 조치를 취하지 아니하였고, 이에 피고인은 입영을 하지 못하였다" -/
  f4 : w.blocked = some true
  /-- [s68] 원문: "지금이라도 당장 입영을 할 의사를 밝힌 점" -/
  f5 : w.willing = some true

theorem holding (w : World) (hf : Findings w) : ¬ Evasion w := by
  refine not_evasion_of_cause w ?_
  refine Or.inr (Or.inl ⟨hf.f4, Or.inr ⟨hf.f5, 20110808, 20110804, dayNum 20110808, hf.f3, hf.f2, ?_, by decide, by decide⟩⟩)
  simp [lastDay, graceDays, hf.f1, hf.f2, dayNum, weekday]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .social
    enlistOn := some 20110804
    offeredOn := some 20110808
    blocked := some true
    willing := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2012No2204
