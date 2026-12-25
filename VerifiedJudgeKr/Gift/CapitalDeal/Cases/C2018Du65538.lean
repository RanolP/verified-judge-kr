import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2020-11-12 선고 2018두65538 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-11-12_2018두65538.md` (sha256 `0db85d395fb6ed5d…`).
문장 대장: `docs/gift38/ledger/2018두65538.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2018Du65538

namespace I1

/-!
## 쟁점 2018두65538-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s25] 원문: "원심이 이 사건 전환이익은 구 상증세법 제42조 제1항 제3호의 증여세 과세대상에 해당한다고 판단하면서"

**미증명** (rule_gap): 제40조의 요건을 갖추지 못해도 제42조 제1항 제3호로 과세할 수 있는지는 조문 사이의 적용관계에 관한 법리이고, 규칙은 제42조 과세요건 전체(기준 금액, 이익 산식)를 닫아 두지 않았다. 특수관계 인정에 따른 제42조 제3항 배제만 증명하면 판단 전제를 그대로 옮기는 것이어서 목표로 삼지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "구 상증세법 제42조 제1항 제3호에 근거하여" -/
  f1 : w.basis = some .reorg

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .reorg }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2018Du65538
