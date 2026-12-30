import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2000-10-27 선고 2000도3792 (오수·분뇨및축산폐수의처리에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2000-10-27_2000도3792.md` (sha256 `281d5b21dccea572…`).
문장 대장: `docs/jeop326/ledger/2000도3792.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2000Do3792

namespace I1

/-!
## 쟁점 2000도3792-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s7] 원문: "판결의 범죄사실과 이 사건 범죄사실이 별개의 범죄를 구성한다고 판단한 원심판결은 정당하고"

**미증명** (no_facts): 순환: "별개의 범죄를 구성한다"(s7)는 다툰 결론이므로 relation = separate로 받지 않았다. 이 사건 범행이 확정판결 뒤의 것이라는 인정이나 범행일도 적혀 있지 않다. "그 이후에 … 계속 운영하여 왔다면"은 일반 법리를 말하는 가정문이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고인에 대하여 확정된 서울지방법원 의정부지원 1998. 6. 2. 선고 98고단371 판결" -/
  f1 : w.prior = some .judgment
  /-- [s7] 원문: "피고인에 대하여 확정된 서울지방법원 의정부지원 1998. 6. 2. 선고 98고단371 판결" -/
  f2 : w.priorFinal = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .judgment
    priorFinal := some true
    coherent := by simp [World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2000Do3792
