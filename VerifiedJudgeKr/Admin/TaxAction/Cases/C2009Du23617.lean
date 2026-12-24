import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2011-03-10 선고 2009두23617 (세무조사결정처분취소·종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-03-10_2009두23617_23624.md` (sha256 `f633742af5818674…`).
문장 대장: `docs/adm19/ledger/2009두23617.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2009Du23617

namespace I1

/-!
## 쟁점 2009두23617-1 — 보정용

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s11] 원문: "세무조사결정은 납세의무자의 권리·의무에 직접 영향을 미치는 공권력의 행사에 따른 행정작용으로서 항고소송의 대상이 된다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: audit_duty, direct_effect
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 세무조사결정" -/
  f1 : w.act = some .auditDecision

theorem holding (w : World) (hf : Findings w) : Reviewable w := by
  exact .imposesDuty (.auditDecision hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .auditDecision }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C2009Du23617
