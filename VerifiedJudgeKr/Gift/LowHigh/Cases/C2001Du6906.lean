import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2003-02-11 선고 2001두6906 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-02-11_2001두6906.md` (sha256 `0620573b519d44f7…`).
문장 대장: `docs/gift35/ledger/2001두6906.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C2001Du6906

namespace I1

/-!
## 쟁점 2001두6906-1 — 보정용

법원의 결론: 저가양수·고가양도에 따른 증여세 과세가 적법하다
[s9] 원문: "이를 기준으로 구 상속세법 제34조의2 제1항에서 말하는 현저히 저렴한 가액의 대가인지 여부를 가려야 한다고 판단한 것은 정당하고"

**미증명** (no_facts): 판결문에 양도일이 없어 70% 수치 기준이 적용되는 시기(From1977)를 끌어낼 수 없다. 그래서 OldGap과 Taxable이 증명되지 않는다. 감정가액이 시가이고 대가가 그 70% 이하라는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제34조의2 제1항" -/
  f1 : w.article = .ita34_2
  /-- [s9] 원문: "원고 2가 특수관계에 있는 원고 1에게 이 사건 부동산을 양도하면서" -/
  f2 : w.direction = .lowPurchase
  /-- [s9] 원문: "감정가액의 68%에 지나지 않는 가액으로 거래한 것" -/
  f3 : ∃ v, v ∈ w.appraisals ∧ w.price * 100 ≤ v * 70

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고 2가 특수관계에 있는 원고 1에게 이 사건 부동산을 양도하면서" -/
  a1 : Related w
  /-- [s9] 원문: "피고들이 시가로 삼은 이 사건 부동산에 대한 감정가액은 공신력 있는 감정기관이 정상적이고 합리적인 방법으로 평가한 것에 해당하므로" -/
  a2 : ∃ v, v ∈ w.appraisals ∧ w.price * 100 ≤ v * 70 ∧ w.appraisalFit v

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ m, Market w m ∧ w.price * 100 ≤ m * 70 := by
  obtain ⟨v, hv, hp, hfit⟩ := ha.a2
  exact ⟨v, .appraisal v hv hfit, hp⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    article := .ita34_2
    price := 68
    appraisals := [100]
    appraisalFit := fun _ => True
    ties := [.acquaintance]
    closeFriend := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨100, by simp [model], by simp [model]⟩⟩, ⟨⟨.acquaintance, by simp [model], by simp [TieQualifies, OldAct, model]⟩, ⟨100, by simp [model], by simp [model], by simp [model]⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001두6906-2 — 보정용

법원의 결론: 저가양수·고가양도에 따른 증여세 과세가 적법하다
[s11] 원문: "원고들 사이의 거래에 경제적 합리성을 인정하기 어렵다고 판단한 것은 정당하고"

**미증명** (rule_gap): 법원이 판단한 것은 거래에 경제적 합리성이 없다는 점인데, 구 상속세법 제34조의2의 규칙(OldAct ∧ Related ∧ OldGap)에는 경제적 합리성 요건이 없고 World에 그 술어도 없다. 이 문단에는 특수관계·시가·양도일을 말하는 구절도 없어 Taxable을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제34조의2 제1항" -/
  f1 : w.article = .ita34_2
  /-- [s11] 원문: "원고 2가 이 사건 부동산을 부득이 원고 1에게 매도하였어야 할 사정이 인정되지 않아" -/
  f2 : w.direction = .lowPurchase

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    article := .ita34_2 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.LowHigh.Cases.C2001Du6906
