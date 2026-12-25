import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1984-11-13 선고 84누414 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-11-13_84누414.md` (sha256 `412e47df9b5873b6…`).
문장 대장: `docs/vat3/ledger/84누414.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C84Nu414

namespace I1

/-!
## 쟁점 84누414-1 — hold-out(사후 검증)

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s14] 원문: "같은 취지의 원심판결은 정당하고"

**미증명** (no_facts): 시행규칙 제1조 제1항의 요건(사업목적 표방, 또는 사업상 목적과 1과세기간 중 1회 이상 취득·2회 이상 판매)을 말하는 구절이 없고(분양일은 별지에만 있음), 사업형태·계속적 의사 구절도 없다. s13의 "건물분양판매업"은 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고들은 1동의 건물을 취득하여 이를 여러 상가점포 등으로 구분 분양하였고" -/
  f1 : w.supplier = some .subject
  /-- [s11] 원문: "여러 상가점포 등으로 구분 분양하였고" -/
  f2 : w.realEstate = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    realEstate := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C84Nu414
