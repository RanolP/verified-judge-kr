import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1986-06-10 선고 84누72 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-06-10_84누72.md` (sha256 `35719e64c5abece8…`).
문장 대장: `docs/inh60/ledger/84누72.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C84Nu72

namespace I1

/-!
## 쟁점 84누72-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s23] 원문: "좀더 심리하여 위 감정원의 평가가액을 이 사건 토지와 건물에 관한 상속개시 당시의 시가로 볼 수 있는지의 여부등을 가려보았어야 할 것인데도"

**미증명** (court_undetermined): 대법원은 감정가액을 상속개시 당시의 시가로 볼 수 있는지를 더 심리하라며 원심을 파기환송했고, 과세관청의 평가가 적법한지 결론을 내지 않았다. 감정가액이 객관적 교환가치를 반영한다는 판단 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법 (1981.12.31. 법률 제3474호로 개정되기 전의것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s8] 원문: "이 사건 상속세의 과세대상물건인 토지와 건물" -/
  f2 : w.cause = .inheritance
  /-- [s8] 원문: "피고가 상속개시 당시로부터 4개월 가량이 경과된 이후에 한국감정원이 상속개시일을 기준으로 평가한 감정가액을 시가로 보고서 한 과세처분" -/
  f3 : w.method = .market ∧ ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some w.baseDate
  /-- [s21] 원문: "한국감정원이 1981.6.17 이 사건 상속세의 과세대상물건중 토지와 건물에 대하여 인근시가, 입지조건, 토지상황 및 효용성등을 참작하여 상속개시 당시의 시가를 235,730,410원으로 평가한 바 있다는 것이고" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some w.baseDate ∧ e.amount = 235730410

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    method := .market
    used := [{ kind := .appraisal, amount := 235730410, date := none, own := true, asOf := some 20000101 }]
    evidence := [{ kind := .appraisal, amount := 235730410, date := none, own := true, asOf := some 20000101 }] }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, ⟨rfl, _, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C84Nu72
