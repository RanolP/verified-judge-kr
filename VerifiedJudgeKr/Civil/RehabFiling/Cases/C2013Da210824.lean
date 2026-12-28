import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2015-06-24 선고 2013다210824 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2015-06-24_2013다210824.md` (sha256 `b5d9a6e2548028d0…`).
문장 대장: `docs/rehab152/ledger/2013다210824.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2013Da210824

namespace I1

/-!
## 쟁점 2013다210824-1 — 검증용(사후 검증)

법원의 결론: 회생채권(정리채권)이다
[s25] 원문: "원고의 회생회사에 대한 손해배상청구권은 회생회사에 대한 회생절차개시 전에 그 주요한 발생원인을 갖춘 것으로서 회생채권에 해당한다고 할 것이다"

**미증명** (rule_conflict): 규칙의 Cause.defect는 주요한 원인의 날을 하자가 발생한 날로 정한다. 하자는 개시일(2009. 5. 6.) 뒤인 2009. 9. 25. 발생했으므로 Rehab118이 부정된다. 법원은 개시 전에 공사를 완료(2004. 8. 30. 준공)했으면 하자가 개시 뒤 발생해도 주요한 발생원인은 개시 전에 갖추어진 것이라고 했다([s22], [s25]).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "회생회사는 2009. 5. 6. 회생절차가 개시되었는데" -/
  f1 : w.act = .drba ∧ w.commence = some 20090506
  /-- [s23] 원문: "이 사건 하자는 설계·감리의 잘못과 함께 회생회사의 시공 과정에서의 잘못으로 인하여 발생한 점" -/
  f2 : w.cause = some .defect
  /-- [s23] 원문: "이 사건 하자는 그 이후인 2009. 9. 25. 발생한 점" -/
  f3 : w.causeOn = some 20090925

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    commence := some 20090506
    cause := some .defect
    causeOn := some 20090925 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2013Da210824
