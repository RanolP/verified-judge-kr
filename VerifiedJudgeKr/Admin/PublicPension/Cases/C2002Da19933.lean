import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2002-07-23 선고 2002다19933 (퇴직급여)

원문: precedent-kr `민사/대법원/대법원_2002-07-23_2002다19933.md` (sha256 `ef4c7956fe4dda34…`).
문장 대장: `docs/opens65/ledger/2002다19933.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2002Da19933

namespace I1

/-!
## 쟁점 2002다19933-1 — 보정용

법원의 결론: 급여 감액사유에 해당하지 않는다
[s17] 원문: "퇴직급여와 퇴직수당 감액 사유에 해당한다고 판단하였으므로, 이러한 원심의 판단에는 구 사립학교교직원연금법 제42조 제1항의 해석을 그르친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: school_clerk
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "사립학교인 ○○대학교 의과대학 부속병원에 기능직 직원으로 입사하여" -/
  f1 : w.scheme = some .school
  /-- [s17] 원문: "사립학교 사무직원으로서" -/
  f2 : w.schoolRole = some .clerk
  /-- [s7] 원문: "원고의 퇴직 후에 사립학교교직원연금법 소정의 퇴직연금과 퇴직수당에서 2분의 1을 감한 금액을 지급한 사실" -/
  f3 : w.part = some .whole
  /-- [s7] 원문: "원고가 재직 중에 위와 같이 형사처벌을 받은 것을 이유로 하여" -/
  f4 : w.reason = some .sentence
  /-- [s7] 원문: "징역 1년 집행유예 2년의 형을 선고받아 확정되었으나" -/
  f5 : w.penalty = some .imprisonment
  /-- [s7] 원문: "징역 1년 집행유예 2년의 형을 선고받아 확정되었으나" -/
  f6 : w.final = some true
  /-- [s7] 원문: "그 후로도 위 사립학교에서 계속 근무하다가 2000. 6. 30. 의원면직으로 퇴직하였는데" -/
  f7 : w.leftBySentence = some false

theorem holding (w : World) (hf : Findings w) : ¬ Ground w .old := by
  simp [Ground, SentenceGround, RoleOk, Governs, hf.f1, hf.f2, hf.f3, hf.f4, hf.f7]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .school
    schoolRole := some .clerk
    part := some .whole
    reason := some .sentence
    penalty := some .imprisonment
    final := some true
    leftBySentence := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2002Da19933
