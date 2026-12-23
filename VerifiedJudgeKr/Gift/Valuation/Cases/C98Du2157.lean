import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1998-12-11 선고 98두2157 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-12-11_98두2157.md` (sha256 `6027cf0fb1479805…`).
문장 대장: `docs/inh60/ledger/98두2157.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C98Du2157

namespace I2

/-!
## 쟁점 98두2157-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "퇴직금 추계액의 계상범위에 대하여는 심리하지 아니한 채"

**미증명** (court_undetermined): 대법원은 순자산가액을 계산할 때 퇴직금 추계액 전액을 부채로 공제해야 하고 50/100만 공제하게 한 시행규칙 제5조 제3항 제3호는 무효라는 법리를 세운 뒤(s14), 원심이 퇴직금 추계액의 계상범위를 심리하지 않았다는 이유로 파기환송했다(s15). 과세관청이 50/100만 공제했는지는 '공제한 것으로 보인다'고만 했을 뿐 확정하지 않았다. 과세관청이 보충적 평가방법으로 평가했다는 사실 문장도 따로 없다(s12~s14는 법령·법리).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old }

theorem consistent : Findings model := by
  exact ⟨rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C98Du2157
