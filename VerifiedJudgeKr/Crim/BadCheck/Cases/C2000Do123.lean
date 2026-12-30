import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2000-05-16 선고 2000도123 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2000-05-16_2000도123.md` (sha256 `7d33a4eba28dea4c…`).
문장 대장: `docs/badcheck2/ledger/2000도123.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2000Do123

namespace I1

/-!
## 쟁점 2000도123-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "소지인에 해당하는지의 여부를 심리하여 만약 그 소지인에 해당한다면 이 사건 공소를 기각하여야 할 것임에도"

**미증명** (court_undetermined): 확인서를 낸 사람들이 분실 당시의 소지인이었는지 심리하라고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s13] 원문: "부정수표단속법 제2조 제4항에 관한 법리를 오해하여" -/
  f2 : w.barInForceAtRuling = some true
  /-- [s12] 원문: "제1심판결 선고일 전인 1999. 9. 27." -/
  f3 : w.wishedOn = some 19990927
  /-- [s12] 원문: "제1심판결 선고일 전인 1999. 9. 27. 공소외 1이" -/
  f4 : w.wishTiming = some .beforeFirstJudgment

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BarApplies w ∧ InTime w w.wishTiming w.wishedOn := by
  exact ⟨⟨Or.inl hf.f1, Or.inl hf.f2⟩, by simp [InTime, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .dishonor
    barInForceAtRuling := some true
    wishedOn := some 19990927
    wishTiming := some .beforeFirstJudgment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2000Do123
