import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2001-10-09 선고 2001도3594 (출판물에의한명예훼손)

원문: precedent-kr `형사/대법원/대법원_2001-10-09_2001도3594.md` (sha256 `f46466b7d82fcec7…`).
문장 대장: `docs/defamation/ledger/2001도3594.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2001Do3594

namespace I1

/-!
## 쟁점 2001도3594-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s32] 원문: "거기에는 피고인에게 허위의 사실을 적시한다는 점에 대한 인식이 있었는지 여부에 대한 심리를 다하지 아니하였거나 명예훼손죄에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있고, 이를 지적하는 상고이유는 이유가 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 무죄는 '중요 부분 진실'·'공익'·'허위 인식 인정 어려움' 판단만으로 닫힌다. 허위 인식은 조문 요건 이름 그대로의 판단이다. 규칙이 쓰는 원자 사실이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "보도자료의 형식으로 부산 시내 각 언론사에 배포하였다" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "허위라고 인식하였다고 인정하기 어렵다" -/
  a1 : ¬ w.knewFalse
  /-- [s28] 원문: "이러한 사실은 모두 객관적 사실과 일치하며" -/
  a2 : w.mainPartTrue
  /-- [s30] 원문: "공공의 이익을 위한 것이다" -/
  a3 : w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    knewFalse := False
    mainPartTrue := True
    publicInterest := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2001Do3594
