import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 1986-06-24 선고 86도830 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_1986-06-24_86도830.md` (sha256 `a6af84452fbb48f3…`).
문장 대장: `docs/wage36/ledger/86도830.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C86Do830

namespace I1

/-!
## 쟁점 86도830-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s12] 원문: "원심의 위와 같은 판단은 정당하게 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: left_before_retirement, loss_by_law
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제30조" -/
  f1 : w.charge = .lsa
  /-- [s8] 원문: "피고인이 대표이사로 있는" -/
  f2 : w.role = some .corpRep
  /-- [s10] 원문: "정리절차개시이후에 퇴직한 근로자" -/
  f3 : w.endKind = some .retire
  /-- [s10] 원문: "피고인은 정리절차개시이후에 퇴직한 근로자에 대하여" -/
  f4 : w.endAfterAuthLost = true
  /-- [s9] 원문: "회사가 회사정리법에 의한 정리절차개시결정을 받게 됨에 따라" -/
  f5 : w.authEvent = some .reorganization

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  have _ := hf.f1
  have _ := hf.f3
  exact exempt_of_lostAuthority w ⟨Or.inl ⟨hf.f2, _, hf.f5⟩, Or.inl hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpRep
    endKind := some .retire
    endAfterAuthLost := true
    authEvent := some .reorganization }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C86Do830
