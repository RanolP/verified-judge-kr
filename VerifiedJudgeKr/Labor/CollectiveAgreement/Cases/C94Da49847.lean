import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1996-06-28 선고 94다49847 (해고무효확인)

원문: precedent-kr `민사/대법원/대법원_1996-06-28_94다49847.md` (sha256 `f8592f1e9ff1f348…`).
문장 대장: `docs/cba32/ledger/94다49847.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C94Da49847

namespace I1

/-!
## 쟁점 94다49847-1 — 검증용(사후 검증)

법원의 결론: 단체협약의 방식이나 체결권한 요건을 갖추지 못했다
[s12] 원문: "이 사건 단체협약은 부산직할시 사하구에 대하여는 그 효력을 미치지 못한다"

이 판결이 스스로 세운 법리로 증명함: party_signs
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "1989. 9. 1. 당시 부산직할시장이 원심 판시의 노동조합과 사이에 이 사건 단체협약을 체결할 무렵" -/
  f1 : w.concludedOn = some 19890901
  /-- [s12] 원문: "부산직할시 사하구는 이 사건 단체협약에 당사자로서 서명날인한 사실이 없음" -/
  f2 : w.employerSign = some .missing
  /-- [s12] 원문: "부산직할시장이 원심 판시의 노동조합과 사이에 이 사건 단체협약을 체결할 무렵" -/
  f3 : w.employerSigner = some .otherGovernment
  /-- [s12] 원문: "각 자치구를 그 구성원으로 하는 사용자단체는 구성되어 있지 아니하였던 것으로 보이고 달리 이 점을 인정할 증거가 없으며" -/
  f4 : w.assocFormed = some false

theorem holding (w : World) (hf : Findings w) : FormDefect w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨hf.f3, hf.f4⟩)))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    concludedOn := some 19890901
    employerSign := some .missing
    employerSigner := some .otherGovernment
    assocFormed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C94Da49847
