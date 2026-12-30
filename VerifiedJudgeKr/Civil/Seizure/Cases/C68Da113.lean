import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1968-03-26 선고 68다113 (퇴직금등)

원문: precedent-kr `민사/대법원/대법원_1968-03-26_68다113.md` (sha256 `98e36dc823ca837a…`).
문장 대장: `docs/seiz246/ledger/68다113.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C68Da113

namespace I1

/-!
## 쟁점 68다113-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s12] 원문: "소외 이순태가 퇴직금중 500,000원을 압류한 것은 부당하나"

**미증명** (court_undetermined): 2분의 1 제한은 "할 수 없다고 하더라도"라는 양보절과 "부당하나"라는 방론에만 나온다. 상고는 불복하지 않은 것과 포기를 이유로 기각되어 압류금지 범위의 결론을 내지 않았다고 보았다. 독립 검토에서 내렸다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고가 피고로 부터 받을 수 있었던 퇴직금은 571,230원" -/
  f1 : w.kind = some .severance
  /-- [s12] 원문: "소외 이순태가 퇴직금중 500,000원을 압류한 것" -/
  f2 : w.seized = some 500000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .severance
    seized := some 500000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C68Da113
