import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1996-01-26 선고 95도1971 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1996-01-26_95도1971.md` (sha256 `a0832b936decee5d…`).
문장 대장: `docs/badcheck2/ledger/95도1971.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C95Do1971

namespace I1

/-!
## 쟁점 95도1971-1 — 보정용

법원의 결론: 제2조 제4항의 공소기각 사유가 없다
[s19] 원문: "준하여 취급할 수 없다"

**미증명** (no_facts): 제권판결이 회수에 해당하지 않는 것은 나오지만, 소지인이 따로 처벌불원 의사를 표시했는지에 관한 구절이 없어 공소기각 사유 전체의 부정은 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "지급거절된 후 그 수표가 제권판결에 의하여 무효로 되어" -/
  f1 : w.recovery = some .nullified

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Recovered w := by
  simp [Recovered, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recovery := some .nullified }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C95Do1971
