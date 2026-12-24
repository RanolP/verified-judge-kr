import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2003-11-13 선고 2003도3606 (공직선거및선거부정방지법위반)

원문: precedent-kr `형사/대법원/대법원_2003-11-13_2003도3606.md` (sha256 `6dddf6e3cb607aa1…`).
문장 대장: `docs/defamation/ledger/2003도3606.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2003Do3606

namespace I1

/-!
## 쟁점 2003도3606-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s14] 원문: "원심의 위와 같은 사실인정과 판단은 모두 정당하고, 거기에 상고이유의 주장과 같은 채증법칙 위배나 심리미진 또는 정당방위에 관한 법리오해 등의 위법이 있다고 할 수 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 위법성 조각은 진실·공공의 이익 판단만으로 닫힌다. 원심의 공익 판단은 공직선거법 제251조 단서의 '상당한 동기' 기준을 함께 쓴 것이라 제310조의 '주요한 동기'와 같은지도 사람이 볼 일이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "개최된 개포3동 구의원 후보자 합동연설회장에서" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "공소외 1이 적시한 위 사실은 진실에 부합하고" -/
  a1 : w.mainPartTrue
  /-- [s13] 원문: "유권자들에게 상대후보자의 자질 등에 대한 충분한 자료를 제공함으로써 적절한 투표권을 행사하도록 하려는 공공의 이익도 상당한 동기가 되었고" -/
  a2 : w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    mainPartTrue := True
    publicInterest := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2003Do3606
