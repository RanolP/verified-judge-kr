import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2013-07-11 선고 2011두4411 (법인세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-07-11_2011두4411.md` (sha256 `45bb68ec3ff0b990…`).
문장 대장: `docs/cit93/ledger/2011두4411.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2011Du4411

namespace I1

/-!
## 쟁점 2011두4411-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s37] 원문: "원심판결을 파기하고, 사건을 다시 심리·판단하게"

**미증명** (court_undetermined): 대법원은 라부안법인이 실질귀속자가 아니라는 부분은 수긍했지만, AIG 모펀드가 외국법인인지와 실지거래가액을 심리하라며 파기환송했다. 처분의 적법 여부가 정해지지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고는 2005. 8. 4. 이 사건 주식 양도소득의 실질적인 귀속자는" -/
  f1 : w.asserted = .securities

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .securities }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2011Du4411
