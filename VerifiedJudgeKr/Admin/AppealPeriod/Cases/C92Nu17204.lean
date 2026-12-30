import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1993-12-24 선고 92누17204 (개별토지가격결정처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-12-24_92누17204.md` (sha256 `29e3bfb8db81e8c7…`).
문장 대장: `docs/admappeal27/ledger/92누17204.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C92Nu17204

namespace I1

/-!
## 쟁점 92누17204-1 — 보정용

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s18] 원문: "위 행정심판청구 자체는 행정심판법 제18조 제3항 소정의 기간 내에 제기되어 적법한 것이라 할 것이다"

**미증명** (vocab_gap): 다툰 점은 공고일에 처분을 안 것으로 의제해 60일을 세는가이다. 법원은 "청구일부터 60일 전에 알았다고 인정할 자료가 없다"(s18)는 이유로 있은 날부터의 180일만 보았는데, 안 날을 알 수 없다는 사정을 담을 known 값이 없다. 180일 안이라는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "피고는 1991.6.29. 이 사건 토지에 대한 개별토지가격을 공고하였고" -/
  f1 : w.acted = some 19910629
  /-- [s18] 원문: "원고등은 같은 해 11.6. 행정심판을 청구하였다" -/
  f2 : w.filed = some 19911106
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.actedMonths = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ f, FiledOn w f ∧ ActedOk w f := by
  exact ⟨19911106, Or.inl hf.f2, Or.inl ⟨19910629, hf.f1, Or.inl ⟨hf.f3, within_of w (by decide)⟩⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acted := some 19910629
    filed := some 19911106 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C92Nu17204
