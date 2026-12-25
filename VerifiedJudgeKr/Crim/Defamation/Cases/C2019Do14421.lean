import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2022-10-27 선고 2019도14421 (출판물에의한명예훼손·모욕)

원문: precedent-kr `형사/대법원/대법원_2022-10-27_2019도14421.md` (sha256 `1292cde422969b64…`).
문장 대장: `docs/defamation/ledger/2019도14421.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2019Do14421

namespace I1

/-!
## 쟁점 2019도14421-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s35] 원문: "이러한 원심의 판단에는 모욕죄의 위법성 판단에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 사회상규 판단('볼 여지가 크다') 하나로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "경멸적인 표현에 해당하는 것으로 보인다" -/
  a1 : w.insulting
  /-- [s23] 원문: "사회상규에 위배되지 않는 정당행위로서" -/
  a2 : w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insulting := True
    socialNormOk := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2019Do14421
