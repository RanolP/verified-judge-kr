import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 1980-09-09 선고 80누232 (행정처분취소(법인세등부과처분취소))

원문: precedent-kr `세무/대법원/대법원_1980-09-09_80누232.md` (sha256 `a9ac285928ed64e9…`).
문장 대장: `docs/rehab152/ledger/80누232.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C80Nu232

namespace I1

/-!
## 쟁점 80누232-1 — 보정용

법원의 결론: 실권되지 않았다
[s18] 원문: "동조에 의한 본건 조세채권의 신고는 적법하다는 등으로 판단한 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: tax_filing_limit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "위 회사에 대한 회사정리절차는" -/
  f1 : w.act = .cra
  /-- [s14] 원문: "1978.1.13 개시되어" -/
  f2 : w.commence = some 19780113
  /-- [s11] 원문: "그 나머지 국세에 대하여는 이는 일반 조세채권으로서" -/
  f3 : w.tax = true
  /-- [s14] 원문: "1978.6.30과 1978.7.21에 그 판시와 같이 전부 이를 신고한 사실" -/
  f4 : ∃ f, w.filedOn = some f ∧ (f = 19780630 ∨ f = 19780721)
  /-- [s14] 원문: "1979.9.18부터 동년 12.3까지의 제 2 회 관계인 집회에 피고가 신고한 위 조세 채권전부 등을 포함하여 정리계획안을 심리하고" -/
  f5 : w.hearingEnd = some 19791203
  /-- [s14] 원문: "1980.1.21 그 관할 법원으로부터 동 정리계획인가 결정을 받은 사실" -/
  f6 : w.confirmed = some true

theorem holding (w : World) (hf : Findings w) : ¬ Forfeited w := by
  obtain ⟨f, hd, hor⟩ := hf.f4
  refine not_forfeited_of_present w (not_absent_of_tax_filed w hf.f3 ?_)
  simp only [NotFiled, hd, hf.f5]
  rcases hor with h | h <;> subst h <;> exact fun hn => hn (Or.inl (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    commence := some 19780113
    tax := true
    filedOn := some 19780630
    hearingEnd := some 19791203
    confirmed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C80Nu232
