import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2021-03-25 선고 2017도17643 (모욕)

원문: precedent-kr `형사/대법원/대법원_2021-03-25_2017도17643.md` (sha256 `ee1807edfd6aa2a0…`).
문장 대장: `docs/defamation/ledger/2017도17643.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2017Do17643

namespace I1

/-!
## 쟁점 2017도17643-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s39] 원문: "이러한 원심판결에는 모욕죄에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 사회상규 판단 하나로 닫힌다. 댓글 흐름·방송 사실에서 사회상규를 끌어내는 규칙은 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "모욕적 표현에 해당하기는 한다" -/
  a1 : w.insulting
  /-- [s29] 원문: "사회상규에 위배되지 않는 행위로서 형법 제20조에 의하여 위법성이 조각된다고 보아야 한다" -/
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

end VJK.Crim.DefamationLedger.Cases.C2017Do17643
