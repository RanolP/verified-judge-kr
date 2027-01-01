import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1983-07-12 선고 83누78 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-07-12_83누78.md` (sha256 `5058dc8a0e59f1f0…`).
원심: 서울고등법원 1983-01-27 선고 82구592, precedent-kr `세무/하급심/서울고등법원_1983-01-27_82구592.md` (sha256 `249f1890d2bd4daa…`).
문장 대장: `docs/pit98/ledger/83누78.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C83Nu78

namespace I1

/-!
## 쟁점 83누78-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s11] 원문: "계약금 이외의 금원인 잔금의 지급일을 그 양도시기로 보아야 한다고 판시한 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: no_middle_pay
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s11] 원문: "잔금의 지급일을 그 양도시기로 보아야 한다" -/
  f3 : w.acquisition = false
  /-- [원심 서울고등법원 1983-01-27 선고 82구592 · a8] 원문: "원고는 1979.5.2. 주택건축용지로 소외 주식회사 삼신 주택에게"
  상급심에서 파기·배척되지 않음: 원심 인정사실이고 상고는 소득세법 제27조 제3항의 적용 여부만 다투었으며 기각됨(s13-s14) -/
  f4 : w.contract = some 19790502
  /-- [원심 서울고등법원 1983-01-27 선고 82구592 · a12] 원문: "같은해 6.1.을 그 양도일로 보아야 하고"
  상급심에서 파기·배척되지 않음: 처분의 내용에 관한 원심 인정사실(a14 "인정할 수 있고 달리 반증없다") -/
  f5 : w.premise = some (.on 19790601)
  /-- [원심 서울고등법원 1983-01-27 선고 82구592 · a8] 원문: "잔금134,000,000원을 같은해 12.31. 이를 지급받기로 약정한"
  상급심에서 파기·배척되지 않음: 원심 인정사실이고 상고는 소득세법 제27조 제3항의 적용 여부만 다투었으며 기각됨(s13) -/
  f6 : w.balanceDue = some 19791231
  /-- [원심 서울고등법원 1983-01-27 선고 82구592 · a8] 원문: "계약금조로 100,000,000원을 동 소외회사로부터 수령하고 잔금134,000,000원을 같은해 12.31. 이를 지급받기로 약정한"
  상급심이 수긍함: [s11] "판시한 조치는 정당하고" -/
  f7 : w.noMiddlePay = true

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  refine Timing.unlawful (b := .balanceDue) (.oldBalanceDue 19791231 ?_ hf.f7 hf.f6) hf.f5 (by simp [Premise.Fits])
  exact Or.inr (Or.inr (Or.inl ⟨hf.f3, by decide⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contract := some 19790502
    balanceDue := some 19791231
    noMiddlePay := true
    premise := some (.on 19790601) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C83Nu78
