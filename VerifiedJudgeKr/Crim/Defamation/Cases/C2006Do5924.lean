import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2007-10-26 선고 2006도5924 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2007-10-26_2006도5924.md` (sha256 `accd8870989e8d49…`).
문장 대장: `docs/defamation/ledger/2006도5924.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2006Do5924

namespace I1

/-!
## 쟁점 2006도5924-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s24] 원문: "원심이 같은 취지에서 이 사건 공소사실에 대하여 피고인들에게 무죄판결을 선고한 조치는 정당하고, 거기에 상고이유의 주장과 같은 채증법칙 위반, 심리미진, 명예훼손죄에 관한 법리오해 등의 위법이 있다고 할 수 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 무죄는 기재 부분마다 '의견'·'명예훼손적 표현 아님' 판단 하나로 닫힌다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "이 사건 유인물을 배포한 행위" -/
  f1 : w.medium = some .printed

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "사실의 적시에 해당한다고 보기 어려우며" -/
  a1 : ¬ w.factStated
  /-- [s24] 원문: "명예훼손적 표현에 해당하지 않으므로" -/
  a2 : ¬ w.defames

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .printed
    factStated := False
    defames := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2006Do5924
