import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2017-06-15 선고 2014두13393 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-06-15_2014두13393.md` (sha256 `8726ce0c52f03362…`).
문장 대장: `docs/vat6/ledger/2014두13393.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2014Du13393

namespace I1

/-!
## 쟁점 2014두13393-1 — 검증용(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s18] 원문: "신탁재산의 이전과 구별되는 재화의 공급이 별도로 존재한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: sale_guarantee_refund
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 토지 위에 건축 중이던 미완성건물(이하 ‘이 사건 건물’이라 한다)" -/
  f1 : w.object = some .building
  /-- [s15] 원문: "대한주택보증은 분양계약자들에게 이미 납부된 계약금과 중도금을 환급한 후" -/
  f2 : w.cause = some .saleGuaranteeRefund
  /-- [s12] 원문: "이 사건 토지에 관하여 대한주택보증 앞으로 신탁등기를 마쳐주었다" -/
  f3 : w.guarantorHoldsTrust = some true
  /-- [s16] 원문: "2011. 11. 10. 원고에게 2010년 1기분 부가가치세 5,449,141,280원을 경정·고지하는" -/
  f4 : w.date < 20111110

theorem holding (w : World) (hf : Findings w) : ¬ Supplied w := by
  exact not_supplied_of_by hf.f2 fun h => h.1 ⟨hf.f3, Nat.lt_trans hf.f4 (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    cause := some .saleGuaranteeRefund
    guarantorHoldsTrust := some true
    date := 20100630 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2014Du13393
