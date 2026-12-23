import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2000-02-11 선고 98두16774 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-02-11_98두16774.md` (sha256 `01df570a115ebe20…`).
문장 대장: `docs/inh60/ledger/98두16774.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C98Du16774

namespace I1

/-!
## 쟁점 98두16774-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s9] 원문: "같은 취지에서 피고의 주장을 배척한 원심의 조치는 정당하고, 거기에 상고이유에서 주장하는 바와 같이 시가의 산정이 어려운 경우에 관한 법리를 오해한 위법이 있다고 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old
  /-- [s7] 원문: "소외 1로부터 이 사건 토지지분을 증여받는 내용의 계약을 체결하고는" -/
  f2 : w.cause = .gift
  /-- [s11] 원문: "이 사건 토지에 대하여 1995. 6. 30. 1995년도 개별공시지가가 ㎡당 400,000원으로 고시되었다는 것이므로" -/
  f3 : w.asset = .land
  /-- [s7] 원문: "피고는 라인주택건설 주식회사로부터 이 사건 토지에 대한 시가감정을 의뢰받은 감정평가사 소외 2가 1995. 6. 15. 당시의 시가를 ㎡당 333,000원으로 평가한 바 있다는 이유로, 이를 기초로 산정한 이 사건 토지의 가액을 전제로 이 사건 법인세 및 농어촌특별세 부과처분을 한 사실" -/
  f4 : w.method = .market
  /-- [s7] 원문: "피고는 라인주택건설 주식회사로부터 이 사건 토지에 대한 시가감정을 의뢰받은 감정평가사 소외 2가 1995. 6. 15. 당시의 시가를 ㎡당 333,000원으로 평가한 바 있다는 이유로, 이를 기초로 산정한 이 사건 토지의 가액을 전제로 이 사건 법인세 및 농어촌특별세 부과처분을 한 사실" -/
  f5 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 19950615 ∧ e.amount = 333000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "마땅히 고려하여야 할 평가요인을 간과하여, 객관적이고 합리적인 방법으로 평가한 가액으로 보기 어려운데다가" -/
  a1 : ∀ e, e ∈ w.used → e.kind = .appraisal → ¬ w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, hu, hk, ho, hd, hamt⟩ := hf.f5
  exact not_lawful_market_of_not_market hf.f4 hu (not_market_of_not_sound (ha.a1 e hu hk))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    asset := .land
    method := .market
    used := [{ kind := .appraisal, amount := 333000, date := none, own := true, asOf := some 19950615 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98두16774-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "그 과세표준 또는 세액이 실제의 과세표준 또는 정당한 세액을 초과하지 아니하게 될 개연성이 있음에도 불구하고, 이 사건 토지의 가액을 1994년도 개별공시지가에 의하여야 함을 전제로 이 사건 부과처분이 위법하다고 판단한 원심의 조치에는 무상으로 받은 자산의 가액평가방법에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있고"

**미증명** (court_undetermined): 대법원은 시가의 산정이 어려운 경우이고(s9) 보충적 평가는 증여 이후 고시된 1995년도 개별공시지가(㎡당 400,000원)에 의하여야 한다고 하면서(s10, s11), 처분 세액이 정당한 세액을 초과하지 않을 '개연성'이 있다는 이유로 파기환송했을 뿐 처분(과세관청의 평가)이 적법하다고 결론 내리지 않았다. 과세관청이 실제로 쓴 평가방법은 감정가액(쟁점 1)이고 보충적 평가방법이 아니다. 어느 연도의 개별공시지가를 쓸 것인지는 규칙에도 어휘에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old
  /-- [s7] 원문: "소외 1로부터 이 사건 토지지분을 증여받는 내용의 계약을 체결하고는" -/
  f2 : w.cause = .gift
  /-- [s11] 원문: "이 사건 토지에 대하여 1995. 6. 30. 1995년도 개별공시지가가 ㎡당 400,000원으로 고시되었다는 것이므로" -/
  f3 : w.asset = .land
  /-- [s11] 원문: "이 사건 부과처분이 기초로 삼은 감정가액인 ㎡당 333,000원" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.amount = 333000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "마땅히 고려하여야 할 평가요인을 간과하여, 객관적이고 합리적인 방법으로 평가한 가액으로 보기 어려운데다가" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .appraisal → e.amount = 333000 → ¬ w.sound e
  /-- [s9] 원문: "달리 기록상 시가로 볼 만한 자료가 없으므로" -/
  a2 : ∀ e, e ∈ w.evidence → ¬ (e.kind = .appraisal ∧ e.amount = 333000) → ¬ MarketValue w e

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    asset := .land
    evidence := [{ kind := .appraisal, amount := 333000, date := none, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩, ⟨?_, ?_⟩⟩
  · intro e _ _ _ h
    exact h
  · intro e _ _ hm
    exact not_market_of_not_sound (fun h => h) hm

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C98Du16774
