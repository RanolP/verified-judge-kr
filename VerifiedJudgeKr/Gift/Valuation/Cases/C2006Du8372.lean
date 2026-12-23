import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2008-12-24 선고 2006두8372 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-12-24_2006두8372.md` (sha256 `14c7864858b9b6ff…`).
문장 대장: `docs/inh60/ledger/2006두8372.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2006Du8372

namespace I2

/-!
## 쟁점 2006두8372-2 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s27] 원문: "위 장부가액이 2001. 6. 30. 당시의 이 사건 건물의 시가로 본 것이 정당하다고 판단한 것은 법령의 적용을 그르치고 폐업시 잔존재화의 시가에 관한 법리를 오해함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (rule_gap): 부가가치세 사건이다. 다투어진 시가는 구 부가가치세법 시행령 제50조 제1항(폐업시 잔존재화의 과세표준)의 시가이고, 상속세 및 증여세법은 법인세법 시행령 제89조 제2항을 거쳐 제61조만 준용된다(s25). 규칙(Lawful)은 상속세 및 증여세법 제60조의 평가 구조만 담고 있어 이 법리를 담지 못한다. 과세관청이 쓴 장부가액도 매매등의 가액이 아니어서 w.method(.market은 매매등의 가액으로 평가)로 옮기지 못했고, 폐업일(2001. 6. 30.)은 상속개시일·증여일이 아니어서 baseDate·cause로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "이 사건 건물의 시가" -/
  f1 : w.asset = .building
  /-- [s26] 원문: "미완성공사(분양) 계정에 이 사건 건물의 가액을 5,769,755,777원으로 계상한 사실, 피고는 이와 같은 대차대조표상에 기재된 재고자산의 장부가액을 원고의 폐업일인 2001. 6. 30. 당시의 이 사건 건물의 시가로 보고" -/
  f2 : ∃ e, e ∈ w.used ∧ e.amount = 5769755777

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "시가에 갈음하여 객관적이고 합리적인 방법으로 평가한 가액이라 볼 수는 없다" -/
  a1 : ∀ e, e ∈ w.used → e.amount = 5769755777 → ¬ w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ e, e ∈ w.used ∧ ¬ w.sound e := by
  obtain ⟨e, he, hamt⟩ := hf.f2
  exact ⟨e, he, ha.a1 e he hamt⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .building
    used := [{ kind := .appraisal, amount := 5769755777, date := none, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, ⟨_, List.mem_singleton.mpr rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2006Du8372
