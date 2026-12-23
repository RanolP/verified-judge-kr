import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1991-09-10 선고 91누5938 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-09-10_91누5938.md` (sha256 `6b76bb04d2e27576…`).
문장 대장: `docs/pit_onehouse/ledger/91누5938.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C91Nu5938

namespace I1

/-!
## 쟁점 91누5938-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s7] 원문: "1세대 1주택에 해당되지 아니하게 되었다고 판단하여 피고의 과세처분을 적법하다고 하고 있는바, 기록과 대조하여 살펴보면 원심의 위판단은 옳고"

**미증명** (no_facts): 판결문에 양도일이 없고, 개정 후 요건(3년 거주 또는 5년 보유)의 충족 여부를 정할 양도일까지의 거주기간도 없다(개정 당시 '이미 1년 이상 거주'뿐). 참조조문의 표기는 '개정되기 전후의 것'이어서 버전 표기로 쓰지 못했다. 양도일과 표기가 모두 없으면 RefDate가 성립하지 않아 ¬ PeriodOk가 형식적으로 나오지만, 그것은 판결문이 날짜를 적지 않았다는 데서 나오는 공허한 증명이라 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transfer = none
  /-- [s7] 원문: "원고가 이 사건 아파트를 1985.11.29.에 취득하여" -/
  f2 : w.acquired = some 19851129
  /-- [s7] 원문: "원고가 이 사건 아파트를 1985.11.29.에 취득하여" -/
  f3 : w.subject = .house ∧ w.apartment = true
  /-- [s7] 원문: "소득세법시행령 제15조 제1항이 개정될 당시에 이미 1년 이상을 거주함으로써" -/
  f4 : ∃ r, w.resMonths = some r ∧ 12 ≤ r

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "위 개정령 공포일로부터 6개월 내에 해당주택을 처분하고 소유권이전등기까지 마친 경우 외에는 개정령은 그 공포 후 최초의 양도분부터 적용된다는 동 개정령 부칙의 규정에 따라" -/
  a1 : ¬ w.transitional

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquired := some 19851129
    apartment := true
    resMonths := some 12 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C91Nu5938
