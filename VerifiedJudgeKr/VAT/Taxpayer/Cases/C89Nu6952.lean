import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1990-04-24 선고 89누6952 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-04-24_89누6952.md` (sha256 `e2fccc02bb5ed77e…`).
문장 대장: `docs/vat3/ledger/89누6952.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C89Nu6952

namespace I1

/-!
## 쟁점 89누6952-1 — hold-out(사후 검증)

법원의 결론: 그 전제가 틀려 처분(의 그 부분)이 위법하다
[s10] 원문: "원고는 사업형태를 갖추고 계속적이고 반복적인 의사로 이 사건 토지 및 건물을 매도한 것이 아니라고 판단한 조치에 수긍이 가고"

**미증명** (other): 법원의 요건 판단이 곧 결론(사업자 정의의 적용)이라 전제로 받아 증명하면 순환이다. 생계를 위해 임대 목적으로 신축했다가 채무변제를 위해 매각한 경위에서 요건 부정을 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "위 대지 및 건물을 소외 1에게 매각한" -/
  f1 : w.supplier = some .subject
  /-- [s8] 원문: "위 대지 및 건물을 소외 1에게 매각한" -/
  f2 : w.realEstate = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "사업형태를 갖추고 계속적이고 반복적인 의사로 이 사건 토지 및 건물을 매도한 것이 아니라" -/
  a1 : ¬ (w.bizForm ∧ w.continuingIntent)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    realEstate := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C89Nu6952
