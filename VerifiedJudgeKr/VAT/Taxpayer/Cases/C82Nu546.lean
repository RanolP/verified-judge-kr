import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1983-07-27 선고 82누546 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-07-27_82누546.md` (sha256 `dbb0d2b47d246750…`).
원심: 서울고등법원 1982-11-17 선고 82구117, precedent-kr `세무/하급심/서울고등법원_1982-11-17_82구117.md` (sha256 `1173ec89ca4a3d98…`).
문장 대장: `docs/vat3/ledger/82누546.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C82Nu546

namespace I1

/-!
## 쟁점 82누546-1 — hold-out(사후 검증)

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s9] 원문: "원고에게 그 납부의무가 있다고 단정한 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 고철을 수집하여 인천제철공업주식회사에 도합 금 2,909,472,810원 상당의 고철을 납품 매도함에 있어서 그 납품명의를 사단법인 국민문고 북부지부의 명의를 빌어서 거래하였다" -/
  f1 : w.supplier = some .underOtherName
  /-- [원심 서울고등법원 1982-11-17 선고 82구117 · a8] 원문: "원고는 그 주소지에서 ○○사라는 상호로 고물상을 경영하는 개인사업자"
  상급심이 수긍함: [s8] "원심의 증거취사나 사실인정에 소론과 같은 위법이 있다고 할 수 없다" -/
  f2 : w.runsSameLine = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "위 거래는 실질상 및 사실상 원고에게 귀속된다" -/
  a1 : w.substantivelyOwn

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Liable w := by
  exact Or.inl ⟨Supplies.substance hf.f1 ha.a1, InBusiness.sameLine hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .underOtherName
    substantivelyOwn := True
    runsSameLine := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C82Nu546
