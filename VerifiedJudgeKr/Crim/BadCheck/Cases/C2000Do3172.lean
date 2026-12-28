import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2001-04-24 선고 2000도3172 (부정수표단속법위반·횡령(인정된죄명:배임))

원문: precedent-kr `형사/대법원/대법원_2001-04-24_2000도3172.md` (sha256 `dbb11bc3b29fa02a…`).
문장 대장: `docs/badcheck2/ledger/2000도3172.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2000Do3172

namespace I1

/-!
## 쟁점 2000도3172-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "좀더 심리하여 소지인의 처벌불원의 의사표시가 있다고 인정되는 경우에는 그 해당 부도수표에 관한 공소는 이를 기각하여야 할 것임에도"

**미증명** (court_undetermined): 서류를 낸 사람들이 의사표시 당시의 소지인이었는지를 더 심리하라고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s17] 원문: "부정수표단속법 제2조 제4항에 관한 법리를 오해하여" -/
  f2 : w.barInForceAtRuling = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BarApplies w := by
  exact ⟨Or.inl hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .dishonor
    barInForceAtRuling := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2000Do3172
