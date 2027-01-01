import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1988-04-12 선고 87누1238 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-04-12_87누1238.md` (sha256 `983e86b0711b3a85…`).
문장 대장: `docs/cit67/ledger/87누1238.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C87Nu1238

namespace I1

/-!
## 쟁점 87누1238-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s12] 원문: "원심의 위 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: nominal_representative
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "영업폐업시까지 아무런 직무집행도 하지 못한 사실" -/
  f1 : w.performed = some false

theorem holding (w : World) (hf : Findings w) : ¬ Upheld w := by
  exact fun h => h.2 (Or.inl (Or.inl hf.f1))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    performed := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C87Nu1238
