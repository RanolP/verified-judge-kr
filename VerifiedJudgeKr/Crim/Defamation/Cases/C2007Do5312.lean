import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2008-11-27 선고 2007도5312 (정보통신망이용촉진및정보보호등에관한법률위반(명예훼손)(피고인1에대하여인정된죄명:명예훼손)·명예훼손)

원문: precedent-kr `형사/대법원/대법원_2008-11-27_2007도5312.md` (sha256 `4fce1a5c5426774e…`).
문장 대장: `docs/defamation/ledger/2007도5312.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2007Do5312

namespace I2

/-!
## 쟁점 2007도5312-2 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s25] 원문: "위 법리와 기록에 비추어 살펴보면 원심의 판단은 정당한 것으로 수긍이 가고, 거기에 상고이유의 주장과 같은 법리오해나 채증법칙 위반으로 인한 사실오인 등의 위법이 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 무죄는 '허위 인식이 있었다고 보기 어렵다'는 판단 하나로 닫힌다. 피고인 1 부분(파기)은 이 쟁점 목록에 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "허위사실이라는 점에 대한 인식이 있었다고 보기 어렵다" -/
  a1 : ¬ w.knewFalse

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewFalse := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2007Do5312
