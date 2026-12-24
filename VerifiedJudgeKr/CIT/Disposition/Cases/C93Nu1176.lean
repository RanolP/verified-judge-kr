import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1994-03-08 선고 93누1176 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-03-08_93누1176.md` (sha256 `ea3982e882774947…`).
문장 대장: `docs/cit67/ledger/93누1176.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C93Nu1176

namespace I1

/-!
## 쟁점 93누1176-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s9] 원문: "원심의 위와 같은 판단도 정당하며"

이 판결이 스스로 세운 법리로 증명함: nominal_representative
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "실질적으로 직무대행자로서의 권한을 행사하지 못하였으므로" -/
  f1 : w.performed = some false

theorem holding (w : World) (hf : Findings w) : Excluded w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    performed := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C93Nu1176
