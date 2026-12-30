import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2021-11-25 선고 2020두47915 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2021-11-25_2020두47915.md` (sha256 `65018196a5d5154e…`).
문장 대장: `docs/stateprop72/ledger/2020두47915.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2020Du47915

namespace I1

/-!
## 쟁점 2020두47915-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s46] 원문: "등을 심리하여 원고에게 이 사건 토지의 점유·사용을 정당화할 법적 지위가 있는지 여부를 판단하였어야 한다"

**미증명** (court_undetermined): 법원은 점유·사용을 묵시적으로 승인한 것으로 "볼 여지가 있다"고만 하고, 정당화할 법적 지위가 있는지를 심리하라며 파기환송했다. 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "국유재산법 제72조, 같은 법 시행령 제71조에 따라" -/
  f1 : w.regime = .state
  /-- [s10] 원문: "국유지인 광명시 (주소 4 생략) 사적지 310㎡" -/
  f2 : w.property = some .stateOwned
  /-- [s15] 원문: "기획재정부장관은 피고에게 이 사건 토지를 관리위탁하였다" -/
  f3 : w.levier = some .entrusted
  /-- [s16] 원문: "2013. 12. 4.부터 2018. 12. 3.까지의 기간에 관하여" -/
  f4 : w.useFrom = some 20131204 ∧ w.useTo = some 20181203
  /-- [s16] 원문: "129,762,920원의 변상금을 부과하였다" -/
  f5 : w.levied = some 129762920 ∧ w.act = some .levySurcharge

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    property := some .stateOwned
    levier := some .entrusted
    useFrom := some 20131204
    useTo := some 20181203
    levied := some 129762920
    act := some .levySurcharge }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2020Du47915
