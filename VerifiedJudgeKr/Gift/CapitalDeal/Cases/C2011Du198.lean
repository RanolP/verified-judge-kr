import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2014-02-27 선고 2011두198 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-02-27_2011두198.md` (sha256 `8adc77d6daeea8e0…`).
문장 대장: `docs/gift38/ledger/2011두198.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2011Du198

namespace I1

/-!
## 쟁점 2011두198-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "간주모집의 방법으로 신주를 배정받았는지 여부에 관하여 나아가 심리하지 아니한 채"

**미증명** (court_undetermined): 간주모집도 모집방법에 포함된다고 한 뒤, 간주모집 해당 여부를 심리하라고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "1주당 500원에, 2005. 10. 31. 신주 9,756,098주를 1주당 1,025원에 각 제3자 배정 방식으로 발행하는 유상증자" -/
  f1 : w.basis = some .capIncrease

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .capIncrease }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2011Du198
