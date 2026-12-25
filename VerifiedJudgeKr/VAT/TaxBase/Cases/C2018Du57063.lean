import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2019-02-28 선고 2018두57063 (부가가치세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-02-28_2018두57063.md` (sha256 `d878d1b225362929…`).
문장 대장: `docs/vat29/ledger/2018두57063.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2018Du57063

namespace I1

/-!
## 쟁점 2018두57063-1 — 검증용(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s22] 원문: "과세표준에서 제외되어야 한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 건물의 입주자들로부터 전유부분 및 공용부분의 전기요금(부가가치세 포함)" -/
  f1 : w.item = .utilityCharge
  /-- [s13] 원문: "일반 관리비 등과는 별도의 항목으로 구분하여 관리비와 함께 수납" -/
  f2 : w.billedApartFromPrice = some true
  /-- [s19] 원문: "개별계량기에 표시된 실제 사용량에 따라 전기요금을 부과하였고, 개별계량기가 설치되지 않은 공용부분에 대하여는 그 부분 전체 전기요금을 입주자들의 각 점포 면적 비율로 나누어 부과" -/
  f3 : w.collectedIsActualCharge = some true

theorem holding (w : World) (hf : Findings w) : ¬ Included w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2, hf.f3] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .utilityCharge
    billedApartFromPrice := some true
    collectedIsActualCharge := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C2018Du57063
