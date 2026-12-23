import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2014-08-28 선고 2013두26989 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-08-28_2013두26989.md` (sha256 `280e70d0d281569a…`).
문장 대장: `docs/inh60/ledger/2013두26989.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2013Du26989

namespace I1

/-!
## 쟁점 2013두26989-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s18] 원문: "이러한 원심의 판단에는 금전채권인 상속재산의 평가에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있고"

**미증명** (court_undetermined): 대법원은 회수 가능성을 의심할 만한 중대한 사유가 발생하여 액면금액으로 평가하는 것이 현저히 불합리한 경우에 "해당한다고 볼 여지가 많다"고만 하고, 이 점을 심리하지 않았다는 이유로 파기환송했다. 처분의 평가방법이 적법한지 위법한지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s7] 원문: "소외 1은 2008. 7. 27. 사망하여 원고들이 그의 재산을 공동으로 상속한 사실" -/
  f2 : w.cause = .inheritance
  /-- [s7] 원문: "소외 1은 2008. 7. 27. 사망하여 원고들이 그의 재산을 공동으로 상속한 사실" -/
  f3 : w.baseDate = 20080727
  /-- [s18] 원문: "금전채권인 상속재산" -/
  f4 : w.asset = .other
  /-- [s18] 원문: "이 사건 상속채권의 액면금액을 상속재산의 가액으로 하여 원고들에게 상속세를 부과한 이 사건 처분" -/
  f5 : w.method = .supplementary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20080727
    asset := .other
    method := .supplementary }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2013Du26989
