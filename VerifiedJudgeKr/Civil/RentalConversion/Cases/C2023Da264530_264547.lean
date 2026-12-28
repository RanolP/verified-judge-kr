import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2025-07-18 선고 2023다264530_264547 (건물인도·소유권이전등기)

원문: precedent-kr `민사/대법원/대법원_2025-07-18_2023다264530_264547.md` (sha256 `1924668d7feddb4c…`).
문장 대장: `docs/rent21/ledger/2023다264530_264547.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2023Da264530_264547

namespace I1

/-!
## 쟁점 2023다264530_264547-1 — 검증용(사후 검증)

법원의 결론: 임차권 양도가 효력이 없다
[s39] 원문: "원고와 피고 사이에 이루어진 임차권 양도계약은 강행법규인 임차권의 양도에 관한 구 임대주택법 등 관련 법령의 규정들에 위반되어 그 효력을 인정할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "피고는 원고로부터 임차권을 양도받을 당시 자기 소유의 아파트를 소유하고 있었으며" -/
  f1 : w.assigneeOwned = some true

theorem holding (w : World) (hf : Findings w) : ¬ AssignmentOk w := by
  exact not_assignment_of_owned w hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assigneeOwned := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023다264530_264547-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s44] 원문: "사회질서에 반하는 법률행위로서 무효라고 볼 여지가 상당하다"

**미증명** (court_undetermined): 무효로 볼 여지가 상당하다고 하고 심리 미진으로 파기환송했다. 분양전환 뒤 전매 약정의 민법 제103조 위반은 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고는 2021. 4. 13. 한국토지주택공사에 분양전환 가격에서 임대차보증금 등을 공제한 잔금을 납부하고, 같은 날 한국토지주택공사와 이 사건 아파트에 관한 분양전환계약을 체결하여" -/
  f1 : w.convDate = some 20210413

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    convDate := some 20210413 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2023Da264530_264547
