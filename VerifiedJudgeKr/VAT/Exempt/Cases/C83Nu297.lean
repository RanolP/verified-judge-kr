import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1983-12-27 선고 83누297 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-12-27_83누297.md` (sha256 `a815c7611bb78e52…`).
문장 대장: `docs/vat26/ledger/83누297.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C83Nu297

namespace I1

/-!
## 쟁점 83누297-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s13] 원문: "면세사업인 묘지임대업의 부수용역이라고는 볼 수 없고"

**미증명** (no_facts): 묘지관리가 묘지임대에 필수적·통상적으로 부수하는지에 관한 거래 관행 사실이 없다. 판결은 '별도로 관리업을 경영하며 대가를 받았다면 부수용역이 아니다'라는 적용 문장 하나뿐이고 이를 일반 법리로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "묘지관리용역의 공급 대가로서 받은 관리비 수입" -/
  f1 : w.activity = .graveManagement
  /-- [s13] 원문: "면세사업인 묘지임대업을 운영하는 원고" -/
  f2 : w.suppliesMain = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .graveManagement
    suppliesMain := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C83Nu297
