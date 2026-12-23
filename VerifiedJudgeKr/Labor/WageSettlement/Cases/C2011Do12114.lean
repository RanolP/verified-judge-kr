import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2014-06-26 선고 2011도12114 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2014-06-26_2011도12114.md` (sha256 `80d93afb01f31bb5…`).
문장 대장: `docs/wage36/ledger/2011도12114.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2011Do12114

namespace I1

/-!
## 쟁점 2011도12114-1 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s12] 원문: "위 공소사실을 무죄로 판단한 원심은 결론에 있어서 정당하고"

**미증명** (vocab_gap): 법원은 포괄임금계약이 근로시간 규제 등 강행법규를 위반했다고 보이지 않고 근로자에게 불이익하여 무효인 부분이 있다고 볼 증거도 없다는 이유로 무죄를 수긍했다(s12). 포괄임금계약의 유효 여부와 그에 따른 미달 법정수당 지급의무는 World에 어휘가 없다. 판결문은 '지급의무가 없다'(¬ owed)고 직접 말하지 않고 계약이 무효라는 증거가 없다고만 했으므로, 무효이면 미달 수당 지급의무가 있다는 법리(s8)를 거쳐야 ¬ owed가 나오는데 그 법리는 규칙에 없다. 그래서 ¬ owed를 판단 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제36조, 제109조 제1항" -/
  f1 : w.charge = .lsa

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .lsa }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2011Do12114
