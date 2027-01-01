import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1991-01-11 선고 90누7432 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-01-11_90누7432.md` (sha256 `fb838b4385ea13df…`).
문장 대장: `docs/cit52/ledger/90누7432.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C90Nu7432

namespace I1

/-!
## 쟁점 90누7432-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s9] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 되고"

**미증명** (rule_gap): 법원은 원고가 대명도기 발행주식의 30%(삼명캐닝은 28% 정도)를 가진 주주라는 사실에서 대명도기·삼명캐닝을 '특수관계 있는 자'로 보았다. 규칙의 TieQualifies는 납세의무자 자신의 30% 출자(investee의 byBase)를 2012. 2. 2. 이후 거래에만 인정하고, 상대방 기준 관계(원고가 상대방의 주주)는 2012년 이후 개시 사업연도에만 인정하므로 f5·f6에서 Related w가 나오지 않는다. 구 시행령 제46조 제1항 아래에서 법인이 출자한 법인을 특수관계자로 본 당시 법리가 규칙에 없다. 법원의 특수관계 판단(a3)을 전제로 쓰면 결론이 나오지만, 그 판단의 근거 사실이 판결문에 있고 규칙이 그것을 받아내지 못하는 것이므로 증명으로 세지 않았다. 또 이 쟁점에는 상대방이 둘(대명도기, 삼명캐닝)인데 World는 상대방 하나만 담으므로 대명도기 거래만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s8] 원문: "대명도기에게 줄자의 집하자금이란 명목으로 대략 3일 내지 7일의 간격을 두고 선급금을 계속 제공하여" -/
  f3 : w.form = .lending
  /-- [s8] 원문: "금전을 무상으로 제공한 것" -/
  f4 : w.price = 0
  /-- [s8] 원문: "총발행주식 3,000주 중 900주를 소유하고 있던 주주" -/
  f5 : .investee none 300 ∈ w.tiesFromTaxpayer
  /-- [s8] 원문: "총발행주식 3,000주 중 900주를 소유하고 있던 주주" -/
  f6 : ∃ h : Holding, h.permille = some 300 ∧ .shareholder h ∈ w.tiesFromCounterparty
  /-- [s8] 원문: "1980.12.경부터 1982.9.경까지 대명도기에게" -/
  f7 : w.actDate < 19830101

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "금전을 무상으로 제공한 것으로서" -/
  a1 : Below w
  /-- [s8] 원문: "경제적 합리성을 결여한 부자연스럽고 불합리한 것" -/
  a2 : ¬ w.rational
  /-- [s8] 원문: "법인세법 제20조 및 같은법시행령 제46조 제1항 소정의 "특수관계 있는 자"에게" -/
  a3 : Related w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TypeMet w ∧ ¬ w.rational := by
  refine ⟨?_, ha.a2⟩
  simp only [TypeMet, hf.f3]
  exact Or.inr (Or.inl hf.f4)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .lending
    price := 0
    actDate := 19820901
    tiesFromTaxpayer := [.investee none 300, .officerOrEmployee]
    tiesFromCounterparty := [.shareholder { permille := some 300 }]
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, by simp [model, World.base], ⟨{ permille := some 300 }, rfl, by simp [model, World.base]⟩, by decide⟩, ⟨⟨1, .comparable { amount := 1 } ⟨by simp [model, World.base], rfl, trivial⟩, by decide, Or.inl (Or.inr (by decide))⟩, ?_, Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C90Nu7432
