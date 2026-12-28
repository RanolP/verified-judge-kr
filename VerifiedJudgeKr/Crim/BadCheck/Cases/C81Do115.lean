import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1981-03-24 선고 81도115 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1981-03-24_81도115.md` (sha256 `22fceb6ba8de7f48…`).
문장 대장: `docs/badcheck2/ledger/81도115.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C81Do115

namespace I1

/-!
## 쟁점 81도115-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s8] 원문: "고의에 관한 증거없이 사실을 단정한 위법이 있다"

**미증명** (court_undetermined): 부도를 예견했다고 볼 자료가 없다고 하여 증거 없는 사실인정을 이유로 파기환송하였고, 죄의 성립 여부를 스스로 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s6] 원문: "피고인 명의의 농업협동조합" -/
  f2 : w.role = some .issuer
  /-- [s6] 원문: "작성 발행하여" -/
  f3 : w.act = some .delivered
  /-- [s6] 원문: "예금부족으로 지급되지 아니하게 하였다" -/
  f4 : w.refusal = some .shortFunds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w ∧ RefusedForListedCause w := by
  exact ⟨by simp [Drawer, hf.f2], hf.f3, Or.inl hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .issuer
    act := some .delivered
    refusal := some .shortFunds }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C81Do115
