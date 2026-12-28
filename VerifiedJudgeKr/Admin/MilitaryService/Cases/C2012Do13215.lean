import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2012-12-26 선고 2012도13215 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_2012-12-26_2012도13215.md` (sha256 `5a81e8a14dbf6b7c…`).
문장 대장: `docs/mil88/ledger/2012도13215.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2012Do13215

namespace I1

/-!
## 쟁점 2012도13215-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s13] 원문: "피고인이 입영하지 아니한 데에는 정당한 사유가 있다고 본 원심의 판단은 모두 정당하고"

이 판결이 스스로 세운 법리로 증명함: blocked, civil_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고인은 소집기일인 2011. 8. 4.(목요일)" -/
  f1 : w.enlistOn = some 20110804
  /-- [s12] 원문: "2011. 8. 8.(월요일) 오전에 퇴원한 후 같은 날 10:49경 병무청으로 전화를 걸어 담당직원에게 지금이라도 입영하게 해 달라고 말하며 입영할 의사를 밝혔으나" -/
  f2 : w.offeredOn = some 20110808
  /-- [s12] 원문: "담당직원은 피고인에게 ‘입영이 불가능하므로 병역법 제88조 제1항에 따라 병역법 위반죄로 고발할 것임’을 안내하였을 뿐 다른 조치를 취하지 아니하였고, 이에 피고인은 입영하지 못한 사실" -/
  f3 : w.blocked = some true
  /-- [m1] 원문: "병역법 제88조 제1항 제2호" -/
  f4 : w.service = some .social
  /-- [s12] 원문: "2011. 8. 8.(월요일) 오전에 퇴원한 후 같은 날 10:49경 병무청으로 전화를 걸어 담당직원에게 지금이라도 입영하게 해 달라고 말하며 입영할 의사를 밝혔으나" -/
  f5 : w.willing = some true

theorem holding (w : World) (hf : Findings w) : ¬ Evasion w := by
  refine not_evasion_of_cause w ?_
  refine Or.inr (Or.inl ⟨hf.f3, Or.inr ⟨hf.f5, 20110808, 20110804, dayNum 20110808, hf.f2, hf.f1, ?_, by decide, by decide⟩⟩)
  simp [lastDay, graceDays, hf.f1, hf.f4, dayNum, weekday]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    enlistOn := some 20110804
    offeredOn := some 20110808
    blocked := some true
    service := some .social
    willing := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2012Do13215
