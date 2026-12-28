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

법원의 결론: 실효된 뒤에는 그 조항이 규율하지 않는다
[s46] 원문: "1995년도 또는 1996년도 임금협정의 효력이 그 후에 새로 체결된 노사합의의 효력발생일 이후에도 그대로 미친다고 보기 어렵다"

**미증명** (no_facts): NotPersists는 종전 협약이 실효된 뒤일 것(AfterLapse)을 요구하는데, 1995년도·1996년도 임금협정의 유효기간이나 실효를 인정한 문장이 없고 실효가 다툼 없다는 구절도 없다. 새 노사합의로 바뀌었다는 점(after = replaced)과 임금 조항이라는 점까지만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1995년도 임금협정을 체결하면서 그 부칙에 ‘부가가치세 경감세액 중 직접수혜분은 임금에 포함하여 계산하였고" -/
  f1 : w.clause = some .wage
  /-- [s45] 원문: "2004. 7. 1.부터 부가가치세 경감세액을 피고 소속 택시기사 개개인에게 전액 현금으로 지급하되, 기존 임금과 달리 별도의 ‘부가세 수당’ 명목으로 지급하기로 합의하였다" -/
  f2 : w.after = some .replaced

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.after = some .replaced ∧ ∃ c, w.clause = some c ∧ Individual c := by
  exact ⟨hf.f2, _, hf.f1, by simp [Individual]⟩

#assert_no_extra_axioms partial_holding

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
