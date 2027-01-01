import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1967-05-02 선고 67다267 (채권가압류이의)

원문: precedent-kr `민사/대법원/대법원_1967-05-02_67다267.md` (sha256 `9a04eb9c400fd52f…`).
문장 대장: `docs/prov288/ledger/67다267.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C67Da267

namespace I1

/-!
## 쟁점 67다267-1 — 보정용

법원의 결론: 신청할 자격이 없다
[s10] 원문: "채권자의 대위에 의하여 행사될 수 없는 권리라 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: subrogation_objection
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이의 신청을 한다는" -/
  f1 : w.remedy = some .objection
  /-- [s10] 원문: "채권가압류에 있어" -/
  f2 : w.measure = some .attachment
  /-- [s10] 원문: "지원용을 대신(대위 한다는 뜻으로 보임)하여 이의 신청을 한다는" -/
  f3 : w.applicant = some .subrogee

theorem holding (w : World) (hf : Findings w) : ¬ Standing w := by
  simp [Standing, hf.f1, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    remedy := some .objection
    measure := some .attachment
    applicant := some .subrogee }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C67Da267
