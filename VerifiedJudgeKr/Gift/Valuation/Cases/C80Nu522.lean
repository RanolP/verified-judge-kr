import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1982-02-09 선고 80누522 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-02-09_80누522.md` (sha256 `193e57659e149c30…`).
문장 대장: `docs/inh60/ledger/80누522.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C80Nu522

namespace I2

/-!
## 쟁점 80누522-2 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s13] 원문: "실제거래가격을 위 주식의 상속개시 당시의 시가로 보고 이에 따라 그 상속재산가액을 산정하여야 한다고 판단한 것은 기록에 비추어 볼 때 정당한 조치로 보여진다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "상속세법 제9조" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "상속세과세표준액을 산정함에 있어서" -/
  f2 : w.cause = .inheritance
  /-- [s9] 원문: "경북농약주식회사와 삼흥제사주식회사의 주식들은 모두 상속세법 시행령 제5조 제5항 나호의 방법에 따라 산정되었고" -/
  f3 : w.method = .supplementary
  /-- [s13] 원문: "경북농약주식회사와 삼흥제사주식회사의 주식에 대한 상속 개시일에 근접하여 이루어진 실제거래가격" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "상속 개시일에 근접하여 이루어진 실제거래가격을 위 주식의 상속개시 당시의 시가로 보고" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .sale → e.own = true → MarketValue w e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, he, hk, ho⟩ := hf.f4
  refine not_lawful_supp_of_market hf.f3 (not_hard_of_market he (ha.a1 e he hk ho)) ?_
  intro hd
  have hn := hd.1
  simp [NewLaw, hf.f1] at hn

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    method := .supplementary
    evidence := [{ kind := .sale, amount := 0, date := none, own := true }]
    sound := fun _ => True
    stable := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ ho
  exact .general e ho True.intro (Or.inr True.intro)

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C80Nu522
