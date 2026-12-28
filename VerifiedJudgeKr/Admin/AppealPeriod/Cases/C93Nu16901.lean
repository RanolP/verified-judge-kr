import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1994-01-25 선고 93누16901 (투전기영업허가거부처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1994-01-25_93누16901.md` (sha256 `34659593452d9841…`).
문장 대장: `docs/admappeal27/ledger/93누16901.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C93Nu16901

namespace I1

/-!
## 쟁점 93누16901-1 — 보정용

법원의 결론: 다시 행정심판을 청구할 수 없다
[s10] 원문: "이와 같은 재결에 대한 행정소송을 제기함에 있어서는 따로이 행정심판을 거칠 필요가 없으므로"

**미증명** (other): 순환: 다툰 점은 피고의 1992. 4. 8. 거부가 독립된 처분인지 의무이행심판청구를 기각한 재결인지다. target := ruling을 전제로 받으면 그 결론을 받는 것이다. 재결로 보면 다시 심판청구를 할 수 없다는 것은 법리(s8)에서 바로 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고는 1992.4.8. 위 허가신청반려처분은 무권한자의 행위로서 무효라고 재결하고" -/
  f1 : w.priorRuling = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorRuling := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93누16901-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "원심이 이점에 관하여는 살펴보지 아니하고 위와 같은 판단을 한 것은 심리를 미진한 것이라고 할 것이다"

**미증명** (court_undetermined): 행정심판을 거쳐야 한다고 가정하더라도 불고지여서 180일 안에 청구하면 된다고 했으나, 언제 심판을 청구했는지는 원심이 살펴보지 않았다고 하여 심리미진으로 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고는 위와 같이 재결을 함에 있어 같은법 제42조 제1항에 따른 심판청구기간을 고지하지 아니한 것이므로" -/
  f1 : w.notice = some .missing
  /-- [s9] 원문: "스스로 원고의 신청을 거부하는 이 사건 처분을 하였다는 것이고" -/
  f2 : w.thirdParty = some false
  /-- [s9] 원문: "피고가 1992. 4. 8.에 한 위 거부처분" -/
  f3 : w.acted = some 19920408
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.actedMonths = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ f, Within w 180 19920408 f → KnownOk w f ∧ ActedOk w f := by
  intro f h
  exact ⟨Or.inl ⟨hf.f1, hf.f2⟩, Or.inl ⟨19920408, hf.f3, Or.inl ⟨hf.f4, h⟩⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    notice := some .missing
    thirdParty := some false
    acted := some 19920408 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.AppealPeriod.Cases.C93Nu16901
