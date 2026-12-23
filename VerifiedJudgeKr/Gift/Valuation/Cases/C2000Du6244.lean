import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2002-06-28 선고 2000두6244 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-06-28_2000두6244.md` (sha256 `4bcdd2eaef1c8ae7…`).
문장 대장: `docs/inh60/ledger/2000두6244.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2000Du6244

namespace I1

/-!
## 쟁점 2000두6244-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s10] 원문: "원심의 위와 같은 인정 및 판단은 정당하고, 거기에 상고이유에서 지적하는 바와 같은 상속재산의 평가방법에 관한 법리오해, 신의칙 위배 등의 위법이 없다"

**미증명** (no_facts): HardToAssess w에는 원심 감정 말고 다른 시가 자료가 없다는(또는 그것들도 시가가 아니라는) 판단이 필요한데, 판결문에는 그것을 따로 말하는 구절이 없다. s9의 "상속개시 당시 또는 상속세 부과 당시 시가를 산정하기 어려울 때에 해당하므로"는 증명하려는 결론(HardToAssess w) 자체여서 판단 전제로 받으면 순환이다. 결론 전체(Lawful w)에 필요한, 과세관청의 처분이 보충적 평가방법을 법령대로 적용했다는 구절(w.suppApplied)도 뚜렷하지 않다. 원심 감정가액이 시가가 아니라는 부분만 partial로 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법시행령(1994. 12. 31. 대통령령 제14469호로 개정되기 전의 것) 제5조 제1항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "원고들이 1993. 9. 10. 아버지인 소외 1의 사망으로 울산 울주군 (주소 1 생략) 답 520㎡(이하 '이 사건 토지'라 한다)를 상속한 사실" -/
  f2 : w.cause = .inheritance
  /-- [s9] 원문: "원고들이 1993. 9. 10. 아버지인 소외 1의 사망으로 울산 울주군 (주소 1 생략) 답 520㎡(이하 '이 사건 토지'라 한다)를 상속한 사실" -/
  f3 : w.baseDate = 19930910
  /-- [s9] 원문: "답 520㎡(이하 '이 사건 토지'라 한다)" -/
  f4 : w.asset = .land
  /-- [s9] 원문: "피고가 이 사건 토지의 인근 토지인 (주소 2 생략) 토지에 대한 개별공시지가를 기준으로 평가한 가액" -/
  f5 : w.method = .supplementary
  /-- [s18] 원문: "원심 감정은 이 사건 토지의 가액평가와 관련하여, 이 사건 토지가 천상지구 토지구획정리지구에 속하여 향후 환지를 받는 등 개발이익이 있다는 이유만으로, 비교표준지로 삼은 (주소 4 생략) 토지(이하 '비교표준지'라 한다)에 비하여 가치가 20% 우월하다고 보아 비교치 1.20을 적용하고 있는 사실" -/
  f6 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원심 감정이, 환지를 받는 등 개발이익이 있다는 이유로 비교치 1.20을 적용한 것은 객관적이고 합리적인 평가방법으로 볼 수는 없다" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .appraisal → ¬ w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ e, e ∈ w.evidence → e.kind = .appraisal → ¬ MarketValue w e := by
  intro e he h
  exact not_market_of_not_sound (ha.a1 e he h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19930910
    asset := .land
    method := .supplementary
    evidence := [{ kind := .appraisal, amount := 0, date := none, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2000Du6244
