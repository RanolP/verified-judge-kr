import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2000-03-24 선고 98두13942 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-03-24_98두13942.md` (sha256 `d8181d99a28eb75c…`).
문장 대장: `docs/inh60/ledger/98두13942.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C98Du13942

namespace I1

/-!
## 쟁점 98두13942-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s10] 원문: "위 각 감정가액 중 원심 감정인 경일 감정평가법인의 감정 결과를 채택하여 이를 기초로 산정한 1주당 가액을 원고의 인수가액과 비교·판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "이 사건 비상장주식의 인수로 인한 이익의 증여의제" -/
  f2 : w.cause = .gift
  /-- [s9] 원문: "이 사건 제1토지의 용도지역은 경지지역 및 산림보존지역이었고 지목은 전 및 답이었으며" -/
  f3 : w.asset = .land
  /-- [s10] 원문: "위 감정평가가 이 사건 증여의제의 시기 이후 상당기간 경과 후에 이루어진 소급감정" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some w.baseDate

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "합리성과 적정성을 갖춘 감정평가라고 할 수 있다" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .appraisal → e.asOf = some w.baseDate → w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ HardToAssess w := by
  obtain ⟨e, he, hk, ho, hd⟩ := hf.f4
  exact not_hard_of_market he (.general e ho (ha.a1 e he hk hd) (Or.inl ⟨hk, hd⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    asset := .land
    evidence := [{ kind := .appraisal, amount := 0, date := none, own := true, asOf := some 20000101 }]
    sound := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ _
  trivial

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C98Du13942
