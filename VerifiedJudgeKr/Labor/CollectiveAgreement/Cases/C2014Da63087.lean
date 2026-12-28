import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2017-06-19 선고 2014다63087 (택시부가세환급금)

원문: precedent-kr `민사/대법원/대법원_2017-06-19_2014다63087.md` (sha256 `cfb58652ef5d88d5…`).
문장 대장: `docs/cba32/ledger/2014다63087.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2014Da63087

namespace I1

/-!
## 쟁점 2014다63087-1 — 검증용(사후 검증)

법원의 결론: 그 조항이 더는 근로관계를 규율하지 않는다
[s46] 원문: "1995년도 또는 1996년도 임금협정의 효력이 그 후에 새로 체결된 노사합의의 효력발생일 이후에도 그대로 미친다고 보기 어렵다"

이 판결이 스스로 세운 법리로 증명함: after_effect
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1995년도 임금협정을 체결하면서 그 부칙에 ‘부가가치세 경감세액 중 직접수혜분은 임금에 포함하여 계산하였고" -/
  f1 : w.clause = some .wage
  /-- [s45] 원문: "2004. 7. 1.부터 부가가치세 경감세액을 피고 소속 택시기사 개개인에게 전액 현금으로 지급하되, 기존 임금과 달리 별도의 ‘부가세 수당’ 명목으로 지급하기로 합의하였다" -/
  f2 : w.after = some .replaced

theorem holding (w : World) (hf : Findings w) : NotPersists w := by
  exact Or.inr (Or.inl hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    clause := some .wage
    after := some .replaced }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2014Da63087
