import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1992-06-09 선고 92누565 (토지수용재결처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_1992-06-09_92누565.md` (sha256 `2edc4c8b59c2bc5a…`).
문장 대장: `docs/admappeal27/ledger/92누565.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C92Nu565

namespace I1

/-!
## 쟁점 92누565-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "이의신청기간을 알렸는지의 여부를 밝혀서 이의의 적법여부를 판단하여야 함에도 불구하고"

**미증명** (court_undetermined): 수용재결서를 송달하면서 이의신청기간을 알렸는지를 밝히라고 파기환송했다. 이의신청기간이 재결서 정본 송달일부터 1월이라는 정함은 일수를 적는 어휘(special)로 옮길 수 없어 두지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이에 불복하여 같은 해 10.24. 피고 위원회에 이의신청을 하자" -/
  f1 : w.filed = some 19901024
  /-- [s7] 원문: "피고 위원회는 1990.7.2. 이 사건 각 토지를 수용하되" -/
  f2 : w.acted = some 19900702
  /-- [s7] 원문: "원고에 대한 손실보상금은 금 118,537,500원으로 한다는 내용의 재결(이하 수용재결이라 한다)을 하였고" -/
  f3 : w.thirdParty = some false
  /-- [s7] 원문: "원고가 위 수용재결서를 1990.7.18. 수령한 후" -/
  f4 : w.known = some (.received 19900718 .self)
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.actedMonths = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.notice = some .missing → Timely w := by
  intro h
  exact timely_of_unnotified w (Or.inl hf.f1) ⟨h, hf.f3⟩ (Or.inl ⟨19900702, hf.f2, Or.inl ⟨hf.f5, within_of w (by decide)⟩⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19901024
    acted := some 19900702
    thirdParty := some false
    known := some (.received 19900718 .self) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C92Nu565
