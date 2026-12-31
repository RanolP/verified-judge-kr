import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1986-09-23 선고 86누200 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-23_86누200.md` (sha256 `2909f1c30bda52fe…`).
문장 대장: `docs/inh60/ledger/86누200.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C86Nu200

namespace I1

/-!
## 쟁점 86누200-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s18] 원문: "원심이 이 사건 증여재산의 증여당시 현황에 의한 가액은 위 감정가액에 의하여야 하고 지방세법상의 과세시가표준액에 의할 것이 아니라고 판단한 조치는 정당하며"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1981.12.31 법률제3474호로 개정되기 전의 것) 제34조의 5" -/
  f1 : w.act = some .old
  /-- [s16] 원문: "그 증여일자인 1979.5.28" -/
  f2 : w.cause = .gift
  /-- [s16] 원문: "그 증여일자인 1979.5.28" -/
  f3 : w.baseDate = 19790528
  /-- [s16] 원문: "피고가 증여재산의 가액평가를 위 감정가액에 의하였다는 것인바" -/
  f4 : w.method = .market
  /-- [s16] 원문: "그 증여일자인 1979.5.28보다 불과 50여일 앞선 4.6자로 한국감정원이 증여재산인 대지와 공장건물에 관하여 인근시가 입지조건, 토지상황 및 효용성 등을 참작하여 그 시가를 감정한 바 있어, 피고가 증여재산의 가액평가를 위 감정가액에 의하였다는 것인바" -/
  f5 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ e.date = some 19790406
  /-- [s16] 원문: "증여재산인 대지와 공장건물" -/
  f6 : w.asset = .land ∨ w.asset = .building

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "그 사이에 시가의 하락이 있었다고 볼 특단의 사정이 없는 이 사건" -/
  a1 : ∀ e, e ∈ w.used → e.date = some 19790406 → ¬ w.fallen e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : PriorAppraisalServes w := by
  obtain ⟨e, he, hk, ho, hd⟩ := hf.f5
  refine ⟨by simp [OldLaw, hf.f1], by rw [hf.f3]; decide, ?_, hf.f4, e, he, hk, ho, ⟨_, hd, by rw [hf.f3]; decide, by rw [hf.f3]; decide⟩, ha.a1 e he hd⟩
  cases hf.f6 with
  | inl h => exact Or.inl h
  | inr h => exact Or.inr (Or.inl h)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    baseDate := 19790528
    asset := .land
    method := .market
    used := [{ kind := .appraisal, amount := 0, date := some 19790406, own := true, appraisers := 1 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C86Nu200
