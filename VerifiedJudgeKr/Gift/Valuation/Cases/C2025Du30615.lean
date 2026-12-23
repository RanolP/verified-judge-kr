import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2026-05-20 선고 2025두30615 (상속세부과처분취소[상속인이 상속받은 토지를 개별공시지가에 의하여 평가하여 상속세 과세표준 및 세액을 신고ㆍ납부하였는데, 과세관청이 구 상속세 및 증여세법 시행령 제49조 제1항 단서에서 정한 기간 내에 발생한 매매사례가액에 기하여 위 토지의 시가를 산정하여 상속세를 결정ㆍ고지한 사건])

원문: precedent-kr `세무/대법원/대법원_2026-05-20_2025두30615.md` (sha256 `b2b8afcb7ba400a1…`).
문장 대장: `docs/inh60/ledger/2025두30615.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2025Du30615

namespace I1

/-!
## 쟁점 2025두30615-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s33] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 구 상증세법 시행령 제49조 제1항 단서에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: special_change
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2020. 12. 22. 법률 제17654호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s9] 원문: "사망하여 상속이 개시되었고" -/
  f2 : w.cause = .inheritance
  /-- [s9] 원문: "2019. 10. 13. 사망하여 상속이 개시되었고" -/
  f3 : w.baseDate = 20191013
  /-- [s14] 원문: "피고는 이 사건 매매가액을 이 사건 토지의 시가로 인정하여" -/
  f4 : w.method = .market
  /-- [s10] 원문: "이 사건 토지 중 각 2,435㎡(이 사건 토지 면적의 각 1/2에 해당하는 면적)에 관하여, 2020. 9. 24. 및 2021. 1. 15. 매매대금을 각 1,470,000,000원으로 정한 매매계약이 체결되었고" -/
  f5 : ∃ e, e ∈ w.used ∧ e.kind = .sale ∧ e.own = true ∧ e.date = some 20200924

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "상속개시일과 매매계약일 사이에 가격변동의 특별한 사정이 없었다는 점에 대해 과세관청의 증명이 필요한데, 피고가 제출한 증거들만으로는 이를 인정할 수 없고" -/
  a1 : ∀ e, e ∈ w.used → e.kind = .sale → ¬ w.stable e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, hu, hk, ho, hd⟩ := hf.f5
  refine not_lawful_market_of_not_market hf.f4 hu (not_market_of_unstable ho ?_ ?_)
  · intro h
    cases h with
    | inl h => rw [hk] at h; exact absurd h.1 (by decide)
    | inr h => exact ha.a1 e hu hk h
  · exact not_datesIn_of hd (not_inPeriod_of hf.f2 hf.f3 rfl)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20191013
    method := .market
    used := [{ kind := .sale, amount := 1470000000, date := some 20200924, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2025Du30615
