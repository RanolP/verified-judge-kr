import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2002-08-23 선고 2000두5531 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-08-23_2000두5531.md` (sha256 `7739f6ba93068b11…`).
문장 대장: `docs/pit88/ledger/2000두5531.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2000Du5531

namespace I1

/-!
## 쟁점 2000두5531-1 — 보정용

법원의 결론: 과세대상인 양도가 있다
[s8] 원문: "양도소득세 과세대상인 자산의 양도와 관련하여 수용의 효력 등에 관한 법리를 오해"

이 판결이 스스로 세운 법리로 증명함: expropriation, no_private_undo
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "이 사건 토지" -/
  f1 : w.asset = some .realEstate
  /-- [s6] 원문: "재개발조합은 같은 해 10. 7. 중토위의 재결에 따른 수용보상금 전액을 공탁하고, 같은 달 22. 이 사건 토지에 관하여 그 명의로 소유권이전등기를 마친 사실" -/
  f2 : w.form = some .expropriation
  /-- [s6] 원문: "재개발조합과 사이에, 수용보상금조로 공탁된 금원을 재개발조합측에 반환하는 대신 보류시설로 정한 41평형 아파트의 입주자격을 부여받는 등 다른 조합원과 동등한 지위를 보장받는 내용의 합의" -/
  f3 : w.undo = .laterAgreement

theorem holding (w : World) (hf : Findings w) : ¬ w.takingFlawed → TransferMet w ∧ ¬ Undone w := by
  intro hx; exact ⟨⟨by simp [InScope, hf.f1], by simp [Onerous, hf.f2]⟩, by simp [Undone, hf.f3, hx]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .expropriation
    undo := .laterAgreement }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C2000Du5531
