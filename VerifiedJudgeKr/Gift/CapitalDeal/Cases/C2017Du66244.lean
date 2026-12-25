import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2021-09-30 선고 2017두66244 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-09-30_2017두66244.md` (sha256 `cb790a5432d80e05…`).
문장 대장: `docs/gift38/ledger/2017두66244.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2017Du66244

namespace I1

/-!
## 쟁점 2017두66244-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s29] 원문: "이익분여의 개념에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_gap): 포합주식·자기주식에 배정한 합병신주를 합병 증여이익 계산에서 어떻게 다루는지(영 제28조 산식)와 자기증여 여부의 쟁점이다. 규칙은 합병 이익의 평가·계산 산식을 담지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "제28조 제3항 내지 제6항에 따라 각 증여세를 부과" -/
  f1 : w.basis = some .merger

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .merger }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2017Du66244
