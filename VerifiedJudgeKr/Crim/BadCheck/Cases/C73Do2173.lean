import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1973-12-11 선고 73도2173 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1973-12-11_73도2173.md` (sha256 `b26e5fba12bb8018…`).
문장 대장: `docs/badcheck2/ledger/73도2173.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C73Do2173

namespace I1

/-!
## 쟁점 73도2173-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s9] 원문: "이 공소사실에는 범죄가 될만한 사실이 포함되지 아니하는 때에 해당한다고 보고 형사소송법 제328조 제1항 제4호에 의하여 공소기각을 한 것은 정당하다"

**미증명** (rule_gap): 다툰 점은 공소사실에 범죄가 될 만한 사실이 없을 때 공소기각을 할지 무죄를 선고할지라는 재판의 형식이다. 규칙은 죄의 성립까지만 다룬다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s9] 원문: "각기 그 제시기일에 제시되지 아니한 사실" -/
  f2 : w.withinPeriod = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.faceDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ PresentedInTime w := by
  simp [PresentedInTime, hf.f2, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    withinPeriod := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C73Do2173
