import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1997-12-26 선고 97누8366 (상속세초과부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-12-26_97누8366.md` (sha256 `14308f014227a5d0…`).
문장 대장: `docs/inh60/ledger/97누8366.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C97Nu8366

namespace I2

/-!
## 쟁점 97누8366-2 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s14] 원문: "그 감정평가액을 상속개시 당시의 현황에 의한 시가로 본 원심의 판단은 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1994. 12. 22. 법률 제4805호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s13] 원문: "상속개시 당시를 기준으로 한 감정평가액" -/
  f2 : w.cause = .inheritance
  /-- [s13] 원문: "감정평가법인 소속인 원심 감정인의 이 사건 부동산에 대한 상속개시 당시를 기준으로 한 감정평가액" -/
  f3 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some w.baseDate

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "용도지역, 이용상황, 주위환경 등이 유사한 비교표준지를 선정한 후 그 현황에 따른 가로조건, 접근조건, 획지조건, 환경조건 등의 개별요인을 비교하고 지가변동률과 인근토지에 대한 거래실례 등을 종합 참작하여 이를 평가한 것은 적정하다 할 것이므로" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .appraisal → e.asOf = some w.baseDate → w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ HardToAssess w := by
  obtain ⟨e, he, hk, ho, hd⟩ := hf.f3
  exact not_hard_of_market he (.general e ho (ha.a1 e he hk hd) (Or.inl ⟨hk, hd⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    evidence := [{ kind := .appraisal, amount := 0, date := none, own := true, asOf := some 20000101 }]
    sound := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ _
  trivial

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C97Nu8366
