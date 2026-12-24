import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1984-05-29 선고 83누712 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-05-29_83누712.md` (sha256 `6c894b27fbfec24f…`).
문장 대장: `docs/vat3/ledger/83누712.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C83Nu712

namespace I1

/-!
## 쟁점 83누712-1 — hold-out(사후 검증)

법원의 결론: 그 전제가 틀려 처분(의 그 부분)이 위법하다
[s11] 원문: "그 용역의 공급에 따른 부가가치세의 납세의무자가 원고 법인이 될 수 없다고 판단한 조치는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1977.7.1부터 1978.5.12까지의 거래는 소외 사단법인 농지개량조합연합회가 사업주체가 되어 공급한" -/
  f1 : w.supplier = some .another

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "별개의 법인인것이 자명하므로" -/
  a1 : ¬ w.samePerson

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable w := by
  refine not_liable_of_not_supplies (fun h => ?_) (by simp [hf.f1])
  cases h <;> simp_all [hf.f1, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .another }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C83Nu712
