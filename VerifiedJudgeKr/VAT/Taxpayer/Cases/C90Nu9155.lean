import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1991-04-23 선고 90누9155 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-04-23_90누9155.md` (sha256 `09bed62fa4b9c572…`).
문장 대장: `docs/vat3/ledger/90누9155.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C90Nu9155

namespace I2

/-!
## 쟁점 90누9155-2 — hold-out(사후 검증)

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s11] 원문: "이 사건 주택 5동의 신축양도행위는 모두 수익을 목적으로 한 것으로서 계속성과 반복성이 있는 사업활동으로 보기에 충분하고"

**미증명** (other): 법원의 요건 판단이 곧 결론(사업자 정의의 적용)이라 전제로 받아 증명하면 순환이다. 판매 5회의 날짜가 없어 1과세기간 2회 이상 판매를 확인할 수 없고, 5동 신축 판매에서 계속성을 끌어내는 수량 기준은 조문·법리에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1986.2.26.부터 1988.3.18.까지 사이에 주택 5동을 신축 판매한" -/
  f1 : w.supplier = some .subject
  /-- [s10] 원문: "주택 5동을 신축 판매한" -/
  f2 : w.realEstate = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "계속성과 반복성이 있는 사업활동" -/
  a1 : w.continuingIntent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    realEstate := true
    continuingIntent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Taxpayer.Cases.C90Nu9155
