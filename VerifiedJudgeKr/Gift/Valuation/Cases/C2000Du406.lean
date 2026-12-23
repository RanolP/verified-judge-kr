import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2001-09-14 선고 2000두406 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-09-14_2000두406.md` (sha256 `9a60fade5adea2ae…`).
문장 대장: `docs/inh60/ledger/2000두406.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2000Du406

namespace I1

/-!
## 쟁점 2000두406-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "원심의 그 사실인정과 판단은 정당하고, 거기에 심리미진의 위법이나 증여재산의 평가방법에 관한 법리오해의 위법이 없다"

**미증명** (no_facts): 판결문이 든 유일한 가액 자료인 1996년 협의수용가액이 왜 증여 당시의 시가가 아닌지(증여일과 수용일 사이의 가격변동, 객관적 교환가치 반영 여부)를 말하는 구절이 없다. 법원은 '협의수용되었을 뿐 증여개시 직전 또는 직후의 거래가액 … 을 찾아 볼 수 없다'고만 했고 증여일도 적지 않았다. 이를 ¬ w.stable e나 ¬ w.sound e로 옮기면 구절보다 더 말하게 된다. '시가를 산정하기 어려울 때에 해당한다'는 구절은 결론(HardToAssess w) 자체여서 판단 전제로 받지 않았다. 개별공시지가 적용이 법령대로였다는(w.suppApplied) 판단 구절도 따로 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1990. 12. 31. 법률 제4283호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "이 사건 증여재산에 대한 증여 당시" -/
  f2 : w.cause = .gift
  /-- [s9] 원문: "보충적 평가방법에 의하여 이 사건 증여 당시의 개별공시지가에 의하여 이 사건 증여재산의 가액을 산정한 이 사건 처분" -/
  f3 : w.method = .supplementary
  /-- [s9] 원문: "이 사건 증여 당시의 개별공시지가에 의하여 이 사건 증여재산의 가액을 산정한" -/
  f4 : w.asset = .land
  /-- [s9] 원문: "1996. 2. 26. 그 중 분할 후의 서울 강남구 (주소 1 생략) 임야 1,391㎡와 같은 해 9월 2일 (주소 2 생략) 임야 89㎡가 서울특별시 강남구에 협의수용되었을 뿐" -/
  f5 : ∃ e, e ∈ w.evidence ∧ e.kind = .expropriation ∧ e.date = some 19960226

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "증여개시 직전 또는 직후의 거래가액이나 공신력 있는 감정기관의 감정가액을 찾아 볼 수 없고, 그 밖에 이 사건 증여재산과 개별요인에 있어 차이가 없는 인근토지의 매매실례에 관한 자료도 찾아볼 수 없다" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind ≠ .expropriation → ¬ MarketValue w e

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    method := .supplementary
    asset := .land
    evidence := [{ kind := .expropriation, amount := 0, date := some 19960226, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ hm
  exact not_market_of_not_sound (fun h => h) hm

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2000Du406
