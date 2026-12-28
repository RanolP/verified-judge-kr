import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1991-12-24 선고 91도2323 (노동쟁의조정법위반)

원문: precedent-kr `형사/대법원/대법원_1991-12-24_91도2323.md` (sha256 `38deee0237806a30…`).
문장 대장: `docs/cba32/ledger/91도2323.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C91Do2323

namespace I1

/-!
## 쟁점 91도2323-1 — 검증용(사후 검증)

법원의 결론: 쟁의행위가 찬반투표·조정 절차의 흠으로 정당성을 잃는다
[s15] 원문: "노동쟁의조정법 제12조제1항에 위배된다고 아니할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "조합원의 직접, 비밀, 무기명투표에 의한 과반수의 찬성없이 1990. 5. 23." -/
  f1 : w.strikeOn = some 19900523
  /-- [s9] 원문: "조합원의 직접, 비밀, 무기명투표에 의한 과반수의 찬성없이" -/
  f2 : w.majorityFound = some false

theorem holding (w : World) (hf : Findings w) : VoteDefect w := by
  exact Or.inr (Or.inl (Or.inl hf.f2))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    strikeOn := some 19900523
    majorityFound := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C91Do2323
