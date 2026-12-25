import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1980-03-11 선고 79누322 (행정처분취소(종합소득세부과처분))

원문: precedent-kr `세무/대법원/대법원_1980-03-11_79누322.md` (sha256 `d65a98a837527de0…`).
문장 대장: `docs/cit67/ledger/79누322.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C79Nu322

namespace I1

/-!
## 쟁점 79누322-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s11] 원문: "이와같은 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: nominal_representative
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 직무집행 정지기간중에도" -/
  f1 : w.suspended = some true

theorem holding (w : World) (hf : Findings w) : Excluded w := by
  exact Or.inr hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suspended := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C79Nu322
