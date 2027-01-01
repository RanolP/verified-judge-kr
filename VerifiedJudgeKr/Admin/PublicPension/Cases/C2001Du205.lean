import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2002-07-26 선고 2001두205 (퇴직급여지급처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2002-07-26_2001두205.md` (sha256 `6ee5ca0833581289…`).
문장 대장: `docs/opens65/ledger/2001두205.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2001Du205

namespace I1

/-!
## 쟁점 2001두205-1 — 보정용

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s8] 원문: "재직기간합산에서 제외한 것이 적법하다고 판단한 것은 이러한 법리에 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: forfeiture_stays, no_status
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고의 '종전 재직기간' 중" -/
  f1 : w.service = some .own
  /-- [s8] 원문: "선고유예의 형이 확정되어 당연퇴직사유에 해당된 이후부터 1980. 7. 14.까지의 재직기간" -/
  f2 : w.servedAfter = some .suspendedImpositionFinal

theorem holding (w : World) (hf : Findings w) : ¬ Counted w := by
  simp only [Counted, hf.f1]
  exact fun h => h.1 (Or.inr (Or.inr (Or.inl ⟨_, hf.f2, trivial⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .own
    servedAfter := some .suspendedImpositionFinal }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2001Du205
