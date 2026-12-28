import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1982-06-22 선고 82도938 (뇌물공여·특정범죄가중처벌등에관한법률위반·폭력행위등처벌에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_1982-06-22_82도938.md` (sha256 `1115f972ba125556…`).
문장 대장: `docs/agg3/ledger/82도938.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C82Do938

namespace I1

/-!
## 쟁점 82도938-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s17] 원문: "위 법률 제8조 제1항 제2호 해당의 1죄만이 성립한다고 볼 것이고"

**미증명** (rule_conflict): 직권으로 가른 점은 1981. 1. 29.에 환급받은 13,625,401원까지 1980년도분으로 합해 47,784,244원의 1죄로 볼 것인가이다. 법원은 과세기간 기준으로 합했으나 규칙은 99도3822 전원합의체(이 판결을 저촉되는 범위에서 변경)를 따라 기수 연도별로 나누므로 이 금액이 빠져 파기된 원심과 같은 묶음(34,158,843원)이 된다. 제2호라는 호는 같지만 법원이 말한 1죄와 액수는 나오지 않으므로 증명으로 세지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "특정범죄가중처벌등에 관한 법률 제8조 제1항 해당 여부" -/
  f1 : w.law = .tax
  /-- [s9] 원문: "각 부가가치세금을 부정한 방법으로 환급받은 사실" -/
  f2 : w.base = some .taxEvasion
  /-- [s11] 원문: "제1기 예정신고 후 14,584,282원, 제1기 확정신고 후 5,749,464원, 제2기 예정신고 후 13,825,097원 및 제2기 확정신고 후 13,625,401원의 각 부가가치 세금을 4회에 걸쳐 부정환급받은 사실을 인정한 후, 이중 1980년도 중에 환급받은 제1기 예정신고 및 확정신고와 제2기 예정신고 후의 3회에 걸친 부정환급분에 대하여는 특정범죄가중처벌등에 관한법률 제8조 제1항 제2호, 조세범처벌법 제9조 제1항 해당의 포괄1죄가 성립되는 것으로 보고, 그 익년인 1981.1.29에 환급받은 제2기 확정신고 후의 부정환급분" -/
  f3 : ∃ c d : Date, 19800101 ≤ c ∧ c ≤ 19801231 ∧ 19800101 ≤ d ∧ d ≤ 19801231 ∧ w.endedOn = some d ∧ w.acts = [⟨.cash 14584282, .self, none, none, some (.vat1 1980)⟩, ⟨.cash 5749464, .self, none, none, some (.vat1 1980)⟩, ⟨.cash 13825097, .self, none, none, some (.on c)⟩, ⟨.cash 13625401, .self, none, none, some (.on 19810129)⟩]
  /-- [s17] 원문: "위 부정환급액 전부의 합계액은 47,784,244원" -/
  f4 : w.exhaustive = true
  /-- [s17] 원문: "1980년도 제1,2기의 부가가치세" -/
  f5 : w.year = some 1980
  /-- [s3] 원문: "서울고등법원 1982.2.18. 선고" -/
  f6 : w.lowerOn = some 19820218
  /-- [s9] 원문: "피고인 1이 (명칭 생략)산업이라는 개인상사를 경영하면서" -/
  f7 : w.outsider = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "부정한 방법에 의한 조세환급의 죄책을 묻기에 충분하고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Aggravated w 2 ∧ AmountIs w 34158843 := by
  obtain ⟨c, d, c1, c2, h1, h2, he, hacts⟩ := hf.f3
  have h1' : (19800101 : Nat) ≤ d := h1
  have h2' : d ≤ (19801231 : Nat) := h2
  have hy : Date.year c = 1980 := by
    unfold Date.year Date at *
    omega
  have hA : AmountIs w 34158843 := by
    refine ⟨hf.f4, ?_⟩
    simp only [hf.f1]
    exact ⟨by rw [hf.f7]; decide, 1980, hf.f5, by rw [hacts]; simp [yearSum, TaxPeriod.due, Gain.value, hy]; decide, by decide⟩
  refine ⟨⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 34158843, ⟨2, 20000000, 2, 3⟩, hA, ?_, rfl⟩, hA⟩
  simp only [Applies, hf.f1, he, hf.f6]
  have hj : (d : Nat) ≤ (19820218 : Nat) := by unfold Date at *; omega
  refine ⟨hj, ?_⟩
  have g1 : (19660326 : Nat) ≤ d := by unfold Date at *; omega
  have g2 : ¬ (19901231 : Nat) ≤ d := by unfold Date at *; omega
  have g3 : ¬ (20060330 : Nat) ≤ d := by unfold Date at *; omega
  have g4 : d < (19901231 : Nat) := by unfold Date at *; omega
  have g5 : d < (20060330 : Nat) := by unfold Date at *; omega
  have g6 : ¬ d < (19660326 : Nat) := by unfold Date at *; omega
  by_cases h : (19801218 : Nat) ≤ d
  · have h' : ¬ d < (19801218 : Nat) := by unfold Date at *; omega
    simp [lightest, versionAt, versions, Version.bracket, weight, List.filter, g1, g2, g3, g4, g5, g6, h, h']
  · have h' : d < (19801218 : Nat) := by unfold Date at *; omega
    simp [lightest, versionAt, versions, Version.bracket, weight, List.filter, g1, g2, g3, g4, g5, g6, h, h']

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.cash 14584282, .self, none, none, some (.vat1 1980)⟩, ⟨.cash 5749464, .self, none, none, some (.vat1 1980)⟩, ⟨.cash 13825097, .self, none, none, some (.on 19801101)⟩, ⟨.cash 13625401, .self, none, none, some (.on 19810129)⟩]
    exhaustive := true
    year := some 1980
    endedOn := some 19801101
    lowerOn := some 19820218
    baseCrime := True
    outsider := some false }

theorem consistent : Findings model ∧ Assessments model := by
  constructor
  · constructor <;> first | rfl | exact ⟨19801101, 19801101, by decide, by decide, by decide, by decide, rfl, rfl⟩
  · constructor <;> trivial

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C82Do938
