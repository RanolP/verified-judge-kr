import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1986-07-22 선고 86누167 (제2차납세의무자지정취소)

원문: precedent-kr `세무/대법원/대법원_1986-07-22_86누167.md` (sha256 `b0c60419df6b61b0…`).
문장 대장: `docs/nts39/ledger/86누167.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C86Nu167

namespace I1

/-!
## 쟁점 86누167-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s24] 원문: "심리를 다하지 아니하므로써 사실을 오인하여 판결에 영향을 미친 위법이 있다고 아니할 수 없으므로 이 점을 지적하는 논지는 이유있다"

**미증명** (court_undetermined): 대법원은 1981·1982 사업연도분에 관하여 원고를 과점주주라고 단정한 원심에 법리오해·채증법칙 위배 또는 심리미진이 있다고 하여 원고 패소부분을 파기하고 다시 심리판단하도록 환송했다(s24, s28). 원고가 책임을 지지 않는다고 스스로 결론 내리지 않았고, 원고가 형식상 주주일 뿐이라는 사실도 인정하지 않았다(실질적으로 지배할 수 있는 위치에 있었던 사실을 인정할 자료가 없다고만 했다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "원고가 소외 주식회사 대림가스의 주주명부에 1981. 및 1982. 사업연도의 같은회사 주식 3,000주의 주주로 등재되어 있는 사실은 쉽게 알아 볼 수 있으나" -/
  f1 : w.role = .shareholder
  /-- [s22] 원문: "원고가 소외 주식회사 대림가스의 주주명부에 1981. 및 1982. 사업연도의 같은회사 주식 3,000주의 주주로 등재되어 있는 사실은 쉽게 알아 볼 수 있으나" -/
  f2 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .registered

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 0, status := .registered }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 86누167-2 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s27] 원문: "원심의 위 조치는 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: holding_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "소외 주식회사 대림가스의 주주명부에" -/
  f1 : w.role = .shareholder
  /-- [s26] 원문: "원고가 1979년도 및 1980년도에 위 회사의 주주이었음을 인정할 아무런 증거가 없고 오히려 위 회사의 주주명부의 기재에 의하면 그 주주가 아니었음이 분명하고" -/
  f2 : ∀ h, h ∈ w.holders → h.rel ≠ .self

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  exact not_obligor_of_not_majority w (by simp [hf.f1]) (not_majority_of_no_self w (fun x hx hs => absurd hs (hf.f2 x hx)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 86누167-3 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s27] 원문: "원심의 위 조치는 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: holding_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s26] 원문: "1983년도에는 같은회사의 주식 3,000주의 주주인 것으로 위 주주명부에 기재되어 있으나" -/
  f2 : w.role = .shareholder
  /-- [s26] 원문: "1983년도 분의 체납국세" -/
  f3 : w.accrualDate < 20070101
  /-- [s26] 원문: "1983년도에는 같은회사의 주식 3,000주의 주주인 것으로 위 주주명부에 기재되어 있으나" -/
  f4 : ∀ h, h ∈ w.holders → h.rel = .self → h.status = .registered

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "원고와 특수관계에 있는 사람들의 보유주식의 총수를 합산하더라도 같은 회사 발행주식총수의 51퍼센트에 미달함이 계산상 분명하므로" -/
  a1 : bpSum w.holders < 5100

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f2]) (not_majority_of_total w ?_)
  intro h
  rcases h with ⟨_, h⟩ | ⟨h, _⟩
  · have h1 := ha.a1
    omega
  · simp [Thr50, hf.f1] at h
    exact absurd h (Nat.not_le.mpr hf.f3)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    accrualDate := 19831231
    holders := [{ rel := .self, bp := 1000, status := .registered }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, bpSum]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.SecondaryLiability.Cases.C86Nu167
