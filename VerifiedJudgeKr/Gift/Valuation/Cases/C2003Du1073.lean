import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2004-10-15 선고 2003두1073 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-10-15_2003두1073.md` (sha256 `38cd3faf3614e2e0…`).
문장 대장: `docs/inh60/ledger/2003두1073.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2003Du1073

namespace I1

/-!
## 쟁점 2003두1073-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s15] 원문: "이러한 원심의 판단은 옳은 것으로 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m6] 원문: "구 상속세및증여세법시행령(1998. 12. 31. 대통령령 제15971호로 개정되기 전의 것) 제49조 제1항 제1호" -/
  f1 : w.act = some .ietga
  /-- [s13] 원문: "상속재산에 포함된 주식회사 흥농종묘" -/
  f2 : w.cause = .inheritance
  /-- [s23] 원문: "이 사건 상속개시일(1998. 3. 26.)" -/
  f3 : w.baseDate = 19980326
  /-- [s13] 원문: "비상장주식 298,801주" -/
  f4 : w.asset = .unlistedShare
  /-- [s13] 원문: "피고가 이 사건 처분을 하면서 상속재산에 포함된 주식회사 흥농종묘(이하 '소외 회사'라 한다)의 비상장주식 298,801주의 시가로 본 위 주식의 양도가액" -/
  f5 : w.method = .market
  /-- [s13] 원문: "비상장주식 298,801주의 시가로 본 위 주식의 양도가액" -/
  f6 : ∃ e, e ∈ w.used ∧ e.kind = .sale ∧ e.own = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "위 주식의 양도가액에는 소외 회사의 경영권 이전에 대한 대가가 포함되어 있으므로 그 양도가액을 시가로 볼 수 없다" -/
  a1 : ∀ e, e ∈ w.used → e.kind = .sale → ¬ w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, hu, hk, ho⟩ := hf.f6
  exact not_lawful_market_of_not_market hf.f5 hu (not_market_of_not_sound (ha.a1 e hu hk))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 19980326
    asset := .unlistedShare
    method := .market
    used := [{ kind := .sale, amount := 0, date := none, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003두1073-2 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s25] 원문: "시행령 제55조 제1항 전문의 규정에 의하여 순자산가액을 산정 하는 것이 옳다고 본 원심의 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 쟁점은 비상장주식의 보충적 평가에서 순자산가액을 이루는 발행법인 소유 부동산을 감정가액으로 평가할 수 있는지(시행령 제55조 제1항 후문)다. 규칙은 시행령 제54조·제55조의 산식을 옮기지 않았다. 또 법원이 배척한 것은 과세관청이 처분에서 쓴 평가방법이 아니라 소송에서 예비적으로 내세운 산정방법이어서 w.method·w.used(과세관청이 쓴 평가방법과 가액)로 옮길 수 없다. 두 감정가액이 시가가 아니라는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m6] 원문: "구 상속세및증여세법시행령(1998. 12. 31. 대통령령 제15971호로 개정되기 전의 것) 제49조 제1항 제1호" -/
  f1 : w.act = some .ietga
  /-- [s23] 원문: "이 사건 상속개시일(1998. 3. 26.)" -/
  f2 : w.baseDate = 19980326
  /-- [s23] 원문: "이 사건 상속개시일" -/
  f3 : w.cause = .inheritance
  /-- [s23] 원문: "보람은행 역삼동 지점에서 담보를 목적으로 한국감정원에 시가감정을 의뢰하여 한국감정원에서 1995. 3. 3. 기준으로 위 각 부동산에 대한 시가감정을 하였고" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.asOf = some 19950303 ∧ e.forFiling = some false
  /-- [s23] 원문: "대구은행 서울지점에서 담보를 목적으로 한국감정원에 시가감정을 의뢰하여 한국감정원에서 1996. 7. 2. 기준으로 위 각 부동산에 대한 시가감정을 하였는바" -/
  f5 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.asOf = some 19960702 ∧ e.forFiling = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "위 감정은 이 사건 상속개시일 당시의 위 각 부동산의 시가를 객관적이고 합리적인 방법으로 평가한 것이라고 보기는 어렵다" -/
  a1 : ∀ e, e ∈ w.evidence → (e.asOf = some 19950303 ∨ e.asOf = some 19960702) → ¬ w.sound e
  /-- [s23] 원문: "이 사건 상속개시일(1998. 3. 26.)보다 3년 이상 전인 1995. 3. 3.과 1년 8개월 이상 전인 1996. 7. 2.을 기준으로 하여 이루어져서 이 사건 상속개시일 당시의 시가를 적정하게 반영하고 있다고 보기 어렵고" -/
  a2 : ∀ e, e ∈ w.evidence → (e.asOf = some 19950303 ∨ e.asOf = some 19960702) → ¬ w.stable e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ e, e ∈ w.evidence → (e.asOf = some 19950303 ∨ e.asOf = some 19960702) → ¬ MarketValue w e := by
  intro e he h
  exact not_market_of_not_sound (ha.a1 e he h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 19980326
    evidence := [{ kind := .appraisal, amount := 0, date := none, own := true, asOf := some 19950303, forFiling := some false }, { kind := .appraisal, amount := 0, date := none, own := true, asOf := some 19960702, forFiling := some false }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨_, List.mem_cons_self _ _, rfl, rfl, rfl⟩, ⟨_, List.mem_cons_of_mem _ (List.mem_singleton.mpr rfl), rfl, rfl, rfl⟩⟩, ⟨?_, ?_⟩⟩
  · intro e _ _ h
    exact h
  · intro e _ _ h
    exact h

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2003Du1073
