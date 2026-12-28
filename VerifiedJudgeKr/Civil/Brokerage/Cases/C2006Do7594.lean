import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2007-01-11 선고 2006도7594 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_2007-01-11_2006도7594.md` (sha256 `329656d35e3e3827…`).
문장 대장: `docs/broker33/ledger/2006도7594.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2006Do7594

namespace I1

/-!
## 쟁점 2006도7594-1 — 보정용

법원의 결론: 금지행위에 해당한다(죄가 성립한다)
[s11] 원문: "구 부동산중개업법 제38조 제1항 제1호에 의하여 처벌한 제1심판결을 유지한 조치는 수긍이 가고"

**미증명** (no_facts): 의뢰를 받은 사실, 보수를 현실로 받은 사실, 여러 번 또는 업으로 한 사실, 알선의 단계를 말하는 구절이 없다. 컨설팅에 부수한 중개도 중개업에 해당할 수 있다는 법리도 규칙에 따로 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "구 부동산중개업법 제38조 제1항 제1호에 의하여 처벌한" -/
  f1 : w.charge = some .unregistered
  /-- [s10] 원문: "구 부동산중개업법 제4조 제1항에 의한 당국의 허가를 받지 아니하고" -/
  f2 : w.registered = some false
  /-- [s10] 원문: "부동산 컨설팅행위에 수반하여 부동산을 중개한 사실" -/
  f3 : w.dealRole = some .intermediary
  /-- [s10] 원문: "부동산을 중개한 사실" -/
  f4 : w.object = some .realEstate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .unregistered
    registered := some false
    dealRole := some .intermediary
    object := some .realEstate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2006Do7594
