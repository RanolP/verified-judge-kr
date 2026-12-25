import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2023-05-18 선고 2023두32839 (법인세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2023-05-18_2023두32839.md` (sha256 `fc96e1906cc7ad56…`).
문장 대장: `docs/gift38/ledger/2023두32839.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2023Du32839

namespace I1

/-!
## 쟁점 2023두32839-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s28] 원문: "이 사건 각 처분이 위법하다고 판단한 원심의 결론은 정당"

**미증명** (rule_gap): 합병이 있는 경우 최근 3년 순손익액 가중평균액(영 제56조 제1항)을 쓸 수 있는지 가르는 주식 평가방법 규칙이 없다. 원심 2022누11246 a65도 법리를 '특별한 사정이 없는 한'으로만 말하고 특별한 사정의 부재를 따로 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고 2에게 증여세" -/
  f1 : w.basis = some .merger

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .merger }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2023Du32839
