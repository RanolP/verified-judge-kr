import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2023-11-02 선고 2018도965 (근로기준법위반·근로자퇴직급여보장법위반)

원문: precedent-kr `형사/대법원/대법원_2023-11-02_2018도965.md` (sha256 `fec71b8a5686a7c8…`).
문장 대장: `docs/minwage6/ledger/2018도965.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2018Do965

namespace I1

/-!
## 쟁점 2018도965-1 — 보정용

법원의 결론: 그 시간은 최저임금액 이상을 지급해야 하는 시간이 아니다
[s27] 원문: "원심은 소정근로가 아닌 연장·야간·휴일근로에 해당하는 시간에 대해서까지 최저임금을 그대로 적용하였다"

이 판결이 스스로 세운 법리로 증명함: beyond_not_payable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "근로기준법 제50조에서 정한 기준근로시간을 초과하는 시간까지 포함하여 실근로시간 전부를 기초로" -/
  f1 : w.hourKind = some .beyondStatutory

theorem holding (w : World) (hf : Findings w) : ¬ w.special → HourNotPayable w := by
  exact fun hs => Or.inl ⟨Or.inl hf.f1, hs⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    hourKind := some .beyondStatutory }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018도965-2 — 보정용

법원의 결론: 그 임금은 비교대상 임금에 산입된다
[s26] 원문: "비교대상 임금에 포함되어야 할 주휴수당은 포함시키지 않았다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "주휴수당은 포함시키지 않았다" -/
  f1 : ∃ m p, w.item = some ⟨.weeklyHoliday, m, p⟩
  /-- [s21] 원문: "공소외인이 받은 월급에서" -/
  f2 : ∀ p, w.item = some p → p.monthly = some true
  /-- [s9] 원문: "경비원 공소외인의 업무 내용과 근무 형태" -/
  f3 : w.taxi = some false
  /-- [s21] 원문: "구 「최저임금법 시행령」 제5조 제1항 제3호" -/
  f4 : w.statedEra = some .old

theorem holding (w : World) (hf : Findings w) : ItemCounts w := by
  obtain ⟨m, p, h⟩ := hf.f1
  have hm := hf.f2 _ h
  refine ⟨_, h, Or.inr (Or.inl ⟨Or.inl hf.f3, .old, Or.inr hf.f4, ?_⟩)⟩
  simp only at hm
  subst hm
  rfl

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some ⟨.weeklyHoliday, some true, none⟩
    taxi := some false
    statedEra := some .old }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2018도965-3 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s29] 원문: "포괄임금제에서 최저임금 미달 여부의 판단 방법 및 미지급 임금과 퇴직금의 산정 방법에 관한 법리를 오해함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 미달 여부와 금액을 다시 산정하도록 파기환송했다. 산정식은 규칙 hourlyLump가 담고 있으나 월급여액과 소정·주휴·가산 반영 시간이 판결문에 숫자로 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "경비원 공소외인의 업무 내용과 근무 형태" -/
  f1 : w.taxi = some false
  /-- [m1] 원문: "구 최저임금법(2018. 6. 12. 법률 제15666호로 개정되기 전의 것) 제6조 제1항, 제4항" -/
  f2 : w.statedEra = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some false
    statedEra := some .old }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.MinimumWage.Cases.C2018Do965
