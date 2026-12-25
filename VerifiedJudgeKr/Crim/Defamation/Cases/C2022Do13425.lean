import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2023-02-02 선고 2022도13425 (명예훼손[명예훼손죄에 관한 위법성조각사유의 해석에 대한 사건])

원문: precedent-kr `형사/대법원/대법원_2023-02-02_2022도13425.md` (sha256 `eb3d61a0bc3c7f85…`).
문장 대장: `docs/defamation/ledger/2022도13425.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2022Do13425

namespace I1

/-!
## 쟁점 2022도13425-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s42] 원문: "결국 공소사실에 기재된 이 사건 게시글의 중요한 부분은 ‘진실한 사실’에 해당되고, 피고인의 주요한 동기·목적이 공공의 이익을 위한 것임이 인정되는 이상, 형법 제310조에 따라 위법성이 조각된다고 봄이 타당함에도, 원심은 판시와 같은 사정만을 이유로 공소사실을 유죄로 판단하였는바, 이러한 원심판단에는 형법 제310조의 위법성조각사유에 대한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 제310조(진실·공익) 판단만으로 닫힌다. 게시 사실은 위법성 조각 결론에서 쓰이지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "게시글의 중요한 부분은 ‘진실한 사실’에 해당한다" -/
  a1 : w.mainPartTrue
  /-- [s36] 원문: "게시글은 주된 의도·목적의 측면에서 공익성이 충분히 인정된다" -/
  a2 : w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mainPartTrue := True
    publicInterest := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2022Do13425
