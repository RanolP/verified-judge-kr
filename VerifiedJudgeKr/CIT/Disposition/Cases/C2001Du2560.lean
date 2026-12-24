import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2002-12-06 선고 2001두2560 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-12-06_2001두2560.md` (sha256 `89982283d73b9a3d…`).
문장 대장: `docs/cit67/ledger/2001두2560.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2001Du2560

namespace I2

/-!
## 쟁점 2001두2560-2 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s15] 원문: "거기에 소득의 현실귀속 등에 관한 법리오해의 위법이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "소외인이 1987. 3. 이래 원고 회사의 대표이사로 근무하여 온" -/
  f1 : w.position = some .registeredRep
  /-- [s14] 원문: "대표이사인 소외인이 이를 모두 자신의 개인용도에 사용하였다고 진술하고" -/
  f2 : w.gain = some .personalUse

theorem holding (w : World) (hf : Findings w) : ActualChargeable w := by
  exact ⟨Or.inl hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .registeredRep
    gain := some .personalUse }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Disposition.Cases.C2001Du2560
