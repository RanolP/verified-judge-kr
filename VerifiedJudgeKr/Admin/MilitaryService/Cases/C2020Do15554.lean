import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2023-03-16 선고 2020도15554 (병역법위반[여호와의 증인 신도인 피고인이 종교적 신념을 이유로 사회복무요원의 복무를 이탈한 경우 병역법위반죄 성립 여부가 문제된 사안])

원문: precedent-kr `형사/대법원/대법원_2023-03-16_2020도15554.md` (sha256 `d3a01ba3bc088e22…`).
문장 대장: `docs/mil88/ledger/2020도15554.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2020Do15554

namespace I1

/-!
## 쟁점 2020도15554-1 — 보정용

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s32] 원문: "사회복무요원의 복무 이행을 거부하는 것은 이 사건 조항의 ‘정당한 사유’에 해당한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: social_conscience
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "여호와의 증인 신도인 피고인이 종교적 신념을 이유로 사회복무요원의 복무 이행을 거부하는 것" -/
  f1 : w.reason = some .conscience
  /-- [s31] 원문: "사회복무요원으로 복무하면서" -/
  f2 : w.service = some .social
  /-- [s31] 원문: "집총이나 군사훈련을 수반하는 병역의무의 이행을 강요받았다거나 그것이 예정되어 있었다고 보이지 않고" -/
  f3 : w.militaryTraining = some false
  /-- [s31] 원문: "병무청장으로부터 그 복무와 관련하여 직접적·구체적으로 지휘·감독을 받았다고 볼 만한 사정도 전혀 엿보이지 않는다" -/
  f4 : w.directCommand = some false

theorem holding (w : World) (hf : Findings w) : NotCause w := by
  exact Or.inl ⟨hf.f1, hf.f2, hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .conscience
    service := some .social
    militaryTraining := some false
    directCommand := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2020Do15554
