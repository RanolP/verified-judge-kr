import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 1992-09-08 선고 91누13670 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-09-08_91누13670.md` (sha256 `ee687518d1af0843…`).
문장 대장: `docs/nts22/ledger/91누13670.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C91Nu13670

namespace I3

/-!
## 쟁점 91누13670-3 — hold-out(사후 검증)

법원의 결론: 납세자의 주장을 배척한다
[s15] 원문: "이를 가리켜 새로운 해석의 소급적용이라고 할 수는 없음에도 불구하고"

이 판결이 스스로 세운 법리로 증명함: ruling_before_accrual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원심이 확정한 바와 같이 이 사건 자기주식의 양도차익에 대한 법인세 납세의무의 성립일이 1987.12.31." -/
  f1 : w.periodEnd = some 19871231
  /-- [s12] 원문: "1987.11.10. 자 법인 22601-3002 예규" -/
  f2 : w.rulingOn = some 19871110
  /-- [s9] 원문: "1987 사업연도의 법인세" -/
  f3 : w.tax = some .corp

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이미 표명된 위 예규들의 내용을 종합, 정리한 것이 위 기본통칙임을 알 수 있다" -/
  a1 : w.restatesPriorRulings

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotRetroactiveRuling w := by
  exact ⟨19871110, 19871231, hf.f2, Accrues.periodEnd 19871231 (Or.inl hf.f3) hf.f1, by decide, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    periodEnd := some 19871231
    rulingOn := some 19871110
    tax := some .corp
    restatesPriorRulings := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Correction.Cases.C91Nu13670
