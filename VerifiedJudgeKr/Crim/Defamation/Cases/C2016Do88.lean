import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2021-09-09 선고 2016도88 (모욕)

원문: precedent-kr `형사/대법원/대법원_2021-09-09_2016도88.md` (sha256 `21a2e6aa2d80b601…`).
문장 대장: `docs/defamation/ledger/2016도88.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2016Do88

namespace I1

/-!
## 쟁점 2016도88-1 — 검증용(사후 검증)

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s12] 원문: "원심의 판단은 정당한 것으로 수긍할 수 있다"

**미증명** (no_facts): 피해자를 지칭한 모욕적 표현과 게시, 사회상규 배척은 있다(s12). 모욕의 고의를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "도로변 등에 게시한 행위" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "모욕적 표현으로서" -/
  a1 : w.insulting
  /-- [s12] 원문: "사회상규에 위배되지 않는 행위라고 보기 어렵다" -/
  a2 : ¬ w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    insulting := True
    socialNormOk := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2016Do88
