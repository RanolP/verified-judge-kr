import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2004-07-09 선고 2003두1059 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-07-09_2003두1059.md` (sha256 `34ffad90d23f6ed0…`).
문장 대장: `docs/cit67/ledger/2003두1059.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2003Du1059

namespace I1

/-!
## 쟁점 2003두1059-1 — 보정용

법원의 결론: 처분(과세)을 위법하다고 보았다
[s34] 원문: "이 사건 인정이자 상당액 전부가 원고 주주들에게 현실귀속된 소득으로 볼 수는 없다"

이 판결이 스스로 세운 법리로 증명함: company_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "원고 주주들이 지급받은 위 가지급금은 원고 회사의 골프장용 부지의 취득자금으로 소요된 것" -/
  f1 : w.fundUse = some .companyBusiness

theorem holding (w : World) (hf : Findings w) : CompanyUse w := by
  simp [CompanyUse, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fundUse := some .companyBusiness }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003두1059-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s35] 원문: "현실귀속소득으로 과세대상에 해당하는지 여부를 판단하여야 할 것"

**미증명** (court_undetermined): 원고 박성철에게 토지 취득 소요자금보다 많이 지급했는지와 그 용도를 심리하라고 파기환송했다.
-/

end I2

namespace I3

/-!
## 쟁점 2003두1059-3 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s51] 원문: "배당소득에 해당하는 것으로 추인할 수 있다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "주주들이다" -/
  f1 : w.position = some .shareholder
  /-- [s46] 원문: "나머지 대금을 원고 회사로부터 직접 지급받았을 뿐만 아니라" -/
  f2 : w.gain = some .salePrice
  /-- [s25] 원문: "배당소득에 해당하게 된 것으로 보고" -/
  f3 : w.disposed = some .dividend

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s41] 원문: "고가로 이 사건 토지를 매입한 것이라고 판단하였다" -/
  a1 : w.overpriced

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Chargeable w := by
  refine Or.inr ⟨?_, Or.inr (Or.inl ⟨hf.f3, hf.f1, ?_⟩)⟩
  · simp [Outflowed, hf.f2, ha.a1]
  · simp [Received, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .shareholder
    gain := some .salePrice
    disposed := some .dividend
    overpriced := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Disposition.Cases.C2003Du1059
