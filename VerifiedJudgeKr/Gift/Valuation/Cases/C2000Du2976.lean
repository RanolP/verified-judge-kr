import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2002-12-06 선고 2000두2976 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-12-06_2000두2976.md` (sha256 `c7f0d75ae1c66089…`).
문장 대장: `docs/inh60/ledger/2000두2976.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2000Du2976

namespace I3

/-!
## 쟁점 2000두2976-3 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s22] 원문: "그 매매가격을 이 사건 상속개시 당시의 시가로 봄이 상당하다고 할 것이다"

**미증명** (no_facts): 과세관청이 처분에서 이 사건 제2부동산을 그 매매가격으로 평가했다는 사실 구절이 없다. 판결문에 있는 것은 그 매매가격을 시가로 보아 산정하여야 한다는 '피고의 주장'(s21, 소송에서의 주장)뿐이어서 w.method = .market과 w.used를 인정사실로 둘 수 없고, 그래서 Lawful w를 끌어내지 못한다. 법원이 실제로 판단한 것은 그 매매가격이 상속개시 당시의 시가라는 점이고, 이 부분은 부분 증명으로 남겼다(다른 허용 목표인 HardToAssess w는 법원 판단과 반대다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1994. 12. 22. 법률 제4805호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s22] 원문: "이 사건 상속개시일로부터 약 3년 8개월 이전에 이루어진 것이기는 하나" -/
  f2 : w.cause = .inheritance
  /-- [s15] 원문: "피상속인이 사망한 1994. 8. 15." -/
  f3 : w.baseDate = 19940815
  /-- [s13] 원문: "③ 같은 리 (주소 6 생략) 전 1,702㎡(다음에는 '이 사건 제2부동산'이라 쓴다)" -/
  f4 : w.asset = .land
  /-- [s22] 원문: "1990. 12. 13. 피상속인이 소외 4에게 이 사건 제2부동산을 매도할 당시의 ㎡당 매매단가는 금 73,126원(= 금 1,440,000,000원 ÷ 19,692㎡)" -/
  f5 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.date = some 19901213 ∧ e.amount = 1440000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "이 사건 매매계약은 일반적인 거래에 따라 이루어진 것으로서 그 매매계약상의 매매가격은 그 당시의 객관적 교환가치를 적정하게 반영한 것" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .sale → e.date = some 19901213 → w.sound e
  /-- [s22] 원문: "이 사건 제2부동산은 그의 매매계약일과 상속개시일 사이에 그 가격의 변동이 없었다고 보이니" -/
  a2 : ∀ e, e ∈ w.evidence → e.kind = .sale → e.date = some 19901213 → w.stable e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ e, e ∈ w.evidence ∧ MarketValue w e := by
  obtain ⟨e, he, hk, ho, hd, _⟩ := hf.f5
  exact ⟨e, he, .general e ho (ha.a1 e he hk hd) (Or.inr (ha.a2 e he hk hd))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19940815
    asset := .land
    evidence := [{ kind := .sale, amount := 1440000000, date := some 19901213, own := true }]
    sound := fun _ => True
    stable := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩⟩, ⟨?_, ?_⟩⟩
  · intro e _ _ _
    trivial
  · intro e _ _ _
    trivial

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.Valuation.Cases.C2000Du2976
