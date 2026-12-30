import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2014-01-23 선고 2013다71180 (추심금)

원문: precedent-kr `민사/대법원/대법원_2014-01-23_2013다71180.md` (sha256 `2773d2632914e128…`).
문장 대장: `docs/seiz246/ledger/2013다71180.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2013Da71180

namespace I1

/-!
## 쟁점 2013다71180-1 — 검증용(사후 검증)

법원의 결론: 채권 전부가 압류금지채권이다
[s12] 원문: "소외인의 퇴직연금채권은 강행법규인 퇴직급여법에 의하여 피압류 적격이 부정되므로"

**미증명** (rule_gap): 순환: 규칙의 special 조항은 다른 법률의 압류금지 조항이 시행 중일 것(banInForce)을 요구한다. 판결이 말하는 퇴직급여법 제7조의 문언은 양도 금지이고, 그것이 압류 금지도 뜻하는지가 원심과 갈린 바로 그 쟁점이다. banInForce = some true는 대법원의 결론에서만 나온다. 양도가 금지된 채권은 압류하지 못한다는 법리(s6, s7)가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 퇴직연금제도에 따른 소외인의 퇴직연금채권 중 1/2에 해당하는 금액에 관하여 이 사건 채권압류 및 추심명령을 받았고" -/
  f1 : w.kind = some .retirementPension
  /-- [s11] 원문: "이 사건 채권압류 및 추심명령을 받았고" -/
  f2 : w.order = some .collect

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.banInForce = some true → Exempt w := by
  intro h
  exact ExemptScope.special hf.f1 (by simp) h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .retirementPension
    order := some .collect }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2013Da71180
