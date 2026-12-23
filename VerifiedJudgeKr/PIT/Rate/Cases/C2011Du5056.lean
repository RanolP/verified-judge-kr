import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2014-02-13 선고 2011두5056 (양도소득세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_2014-02-13_2011두5056.md` (sha256 `323267c7fca96c49…`).
문장 대장: `docs/pit104/ledger/2011두5056.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2011Du5056

namespace I1

/-!
## 쟁점 2011두5056-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s18] 원문: "원심의 판단에는 부동산에 관한 물권을 취득하기 위한 계약에서의 명의신탁약정에 따른 등기의 효력 및 그 증명책임에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 재건축조합이 명의신탁 약정사실을 알았다는 점에 대한 피고의 증명이 없는 한 소외 1이 신규아파트 1/4 지분을 소유한다고 볼 수 없다고만 하고(s15), 처분의 적법 여부는 정하지 않은 채 다시 심리하도록 환송하였다(s21). 판결문에는 양도 주택의 양도일과 그 지분을 뺀 1세대의 주택 수를 확정하는 구절도 없어, 처분이 위법하다고 읽더라도 주택 수 부족(¬ Applies w)을 끌어낼 사실이 없다. 명의신탁 지분의 소유 귀속을 옮길 어휘도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "‘1세대 3주택 이상에 해당하는 주택의 양도’에 관한 60%의 세율을 적용한 이 사건 양도소득세 부과처분" -/
  f1 : w.applied = .multiHouse 3

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .multiHouse 3 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2011Du5056
