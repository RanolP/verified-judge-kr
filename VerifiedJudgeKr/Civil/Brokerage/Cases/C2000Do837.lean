import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2000-06-19 선고 2000도837 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_2000-06-19_2000도837.md` (sha256 `95765ab30f656967…`).
문장 대장: `docs/broker33/ledger/2000도837.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2000Do837

namespace I1

/-!
## 쟁점 2000도837-1 — 보정용

법원의 결론: 금지행위에 해당한다(죄가 성립한다)
[s8] 원문: "처벌한 제1심판결을 유지한 조치는 수긍이 가고"

**미증명** (no_facts): 의뢰를 받은 사실과 수수료를 현실로 받은 사실을 말하는 구절이 없다(s7은 일반 법리다). 업으로 했다는 구절도 금원대여의 중개에 관한 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "제4조 제1항에 의한 당국의 허가를 받지 아니하고" -/
  f1 : w.registered = some false
  /-- [s8] 원문: "부동산의 담보설정 등 권리의 득실, 변경에 관한 행위를 함께 중개한 사실" -/
  f2 : w.dealRole = some .intermediary
  /-- [s8] 원문: "부동산의 담보설정 등 권리의 득실, 변경에 관한 행위를 함께 중개한 사실" -/
  f3 : w.stage = some .forming
  /-- [s8] 원문: "제4조 제1항에 의한 당국의 허가를 받지 아니하고 금원대여에 수반되는 부동산의 담보설정 등 권리의 득실, 변경에 관한 행위를 함께 중개한 사실을 유죄로 인정하고" -/
  f4 : w.charge = some .unregistered

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "부동산의 담보설정" -/
  a1 : ObjectOk w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.charge = some .unregistered ∧ w.registered = some false ∧ BrokerageAct w := by
  exact ⟨hf.f4, hf.f1, brokerageAct_of_forming w ha.a1 hf.f2 hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    registered := some false
    dealRole := some .intermediary
    stage := some .forming
    charge := some .unregistered
    objectCovered := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨by simp [ObjectOk, model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2000Do837
