import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2023-08-18 선고 2023두37315 (재산세부과처분등취소청구)

원문: precedent-kr `세무/대법원/대법원_2023-08-18_2023두37315.md` (sha256 `bc74d7e08219fe0c…`).
문장 대장: `docs/prop107/ledger/2023두37315.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2023Du37315

namespace I1

/-!
## 쟁점 2023두37315-1 — 검증용(사후 검증)

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s20] 원문: "원심의 판단에 상고이유 주장과 같이 실질과세원칙"

이 판결이 스스로 세운 법리로 증명함: reclaimed_land_owner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "지방세법 제107조 제1항" -/
  f1 : 20110101 ≤ w.taxDate
  /-- [s15] 원문: "원고가 사업시행자, 매립면허취득자로서 또는 지방자치단체로부터 인수받아" -/
  f2 : w.holding = some .completedReclamation

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "이 사건 토지는 농업생산기반시설 등에 해당하지 아니하여" -/
  a1 : ¬ w.publicFacility

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Liable w := by
  exact Or.inl ⟨Or.inl (Nat.le_trans (by decide) hf.f1), ActualOwner.completedReclamation hf.f2 ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20200601
    holding := some .completedReclamation }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C2023Du37315
