import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2023-10-26 선고 2022두51567 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-10-26_2022두51567.md` (sha256 `9153b0ab812e7ec0…`).
문장 대장: `docs/gift38/ledger/2022두51567.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2022Du51567

namespace I1

/-!
## 쟁점 2022두51567-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s34] 원문: "구 상증세법 제42조 제1항 제3호에 따라 증여재산가액을 산정하여 증여세를 과세할 수 있다"

**미증명** (rule_gap): 제42조 제1항 제3호 과세에 제4조의2(경제적 실질) 요건까지 필요한지와 제40조와의 관계라는 법리 쟁점이다. 규칙에 제4조의2가 없고, 제42조 과세요건 전체를 닫지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "제42조 제1항 제3호에 따른 증여세(가산세 포함)를 각 부과·고지" -/
  f1 : w.basis = some .reorg

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .reorg }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2022Du51567
