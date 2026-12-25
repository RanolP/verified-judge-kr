import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1987-03-24 선고 86누489 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-03-24_86누489.md` (sha256 `dd60893b1d2ce5d6…`).
문장 대장: `docs/vat3/ledger/86누489.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C86Nu489

namespace I1

/-!
## 쟁점 86누489-1 — hold-out(사후 검증)

법원의 결론: 그 전제가 틀려 처분(의 그 부분)이 위법하다
[s11] 원문: "원고는 이에 관하여 부가가치세의 납세의무가 없다고 판시하고 있는 바"

**미증명** (other): 다툼은 기계 양도가 사업과 관련·부수하는지이고, s11의 "사업과 관련없이"가 곧 그 답이라 증명의 근거로 삼으면 순환이다. ¬Liable에는 양도 자체의 사업성(사업형태·계속적 의사, 부동산매매업) 부정도 필요한데 그 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "그중 자동차부속품을 생산하던 기계를 그해 5.31 소외 유채흥에게 금 5,600만원에 매도한" -/
  f1 : w.supplier = some .subject
  /-- [s11] 원문: "원고는 아동복제조업을 하는 사업자" -/
  f2 : w.runsBusiness = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이 사건 기계의 양도는 그 사업과 관련없이 이루어진 경우" -/
  a1 : ¬ w.incidental

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    runsBusiness := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C86Nu489
