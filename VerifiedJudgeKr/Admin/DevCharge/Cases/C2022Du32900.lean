import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2022-05-26 선고 2022두32900 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2022-05-26_2022두32900.md` (sha256 `a3c9e981c7183677…`).
문장 대장: `docs/devcharge5/ledger/2022두32900.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2022Du32900

namespace I1

/-!
## 쟁점 2022두32900-1 — 검증용(사후 검증)

법원의 결론: 개발비용으로 공제하지 않는다
[s25] 원문: "원고가 지하수 관정 시설을 설치하는 데에 들인 비용은 이 사건 토지 자체의 객관적인 가치의 증가에 기여한 비용에 포함되지 않는다"

**미증명** (rule_gap): 순환: 다툰 것은 지하수 관정 시설 설치비용이 제11조 제1항 제1호의 순공사비로서 개발비용인가인데, 규칙은 이를 평가 술어 related로만 정한다. s25의 평가를 ¬ related로 받으면 결론을 되풀이한다. 토지 자체의 객관적 가치 증가에 기여해야 개발비용이라는 법리(s18)와 지하수개발·이용권은 토지소유권과 별개라는 법리(s19, s20)는 규칙에 없다. 기부채납 조건을 이행하지 않은 사실(s14)로 기부채납 항목을 부정할 수는 있으나 법원이 판단한 이유가 아니어서 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고가 들인 지하수 관정 시설 설치비용" -/
  f1 : w.spent = some true
  /-- [s10] 원문: "지하수 관정 시설 등의 기부채납을 조건으로" -/
  f2 : w.byLawOrCondition = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    spent := some true
    byLawOrCondition := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2022Du32900
