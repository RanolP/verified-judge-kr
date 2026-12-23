import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2013-09-26 선고 2012도6537 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2013-09-26_2012도6537.md` (sha256 `108cca52feb9524a…`).
문장 대장: `docs/wage36/ledger/2012도6537.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2012Do6537

namespace I1

/-!
## 쟁점 2012도6537-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s20] 원문: "충분히 심리한 후에 공소외 2가 근로자에 해당하는지 여부를 판단하였어야 한다"

**미증명** (court_undetermined): 법원은 등기이사인 공소외 2가 근로자에 그친다고 '쉽게 단정하기는 어렵다'고만 하고, 근로자인지를 충분히 심리해 판단하라며 심리미진으로 파기환송했다(s18, s20, s21). 근로자가 아니라는 판단도, 근로자라는 판단도 내리지 않았으므로 w.worker나 그 부정을 판단 전제로 받을 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제2조 제1항 제1호, 제36조, 제109조 제1항" -/
  f1 : w.charge = .lsa

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .lsa }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2012Do6537
