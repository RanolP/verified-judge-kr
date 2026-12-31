import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2011-01-13 선고 2008두9140 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-13_2008두9140.md` (sha256 `c50b3cf6618cebcf…`).
문장 대장: `docs/pit101/ledger/2008두9140.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2008Du9140

namespace I1

/-!
## 쟁점 2008두9140-1 — 보정용

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s38] 원문: "그와 같이 한 피고의 이 사건 처분은 적법하다"

이 판결이 스스로 세운 법리로 증명함: listed_market
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "제101조 제1항" -/
  f1 : w.basis = .art101
  /-- [s35] 원문: "2001. 7. 31." -/
  f2 : w.actDate = some 20010731
  /-- [s35] 원문: "직전일의 협회중개시장 종가인 9,900원에 양도한 사실" -/
  f3 : w.deal = .sale
  /-- [s35] 원문: "9,900원" -/
  f4 : w.price = 9900
  /-- [s35] 원문: "거래일 직전일의 협회중개시장 종가인 9,900원" -/
  f5 : w.asset = .listedShare
  /-- [s35] 원문: "이 사건 주식을 장외거래를 통하여" -/
  f6 : w.income = .transfer
  /-- [s38] 원문: "양도일 이전·이후 각 2월간에 공표된 매일의 증권업협회 기준가격의 평균액 9,949원에 할증률 20%의 최대주주 할증가액을 가산한 11,938원" -/
  f7 : w.listedValuation = some 11938

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s35] 원문: "특수관계자인 주식회사 로커스" -/
  a1 : w.relatedFound

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DeniedType w := by
  refine ⟨by simp [IncomeCovered, hf.f1, hf.f6], Or.inr (Or.inr (Or.inr ha.a1)), ?_⟩
  simp only [TypeMet, hf.f1, hf.f3]
  exact ⟨11938, .listed 11938 hf.f5 hf.f7, by rw [hf.f4]; decide, Or.inr (Or.inr (by rw [hf.f4]; decide))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    actDate := some 20010731
    deal := .sale
    price := 9900
    asset := .listedShare
    income := .transfer
    listedValuation := some 11938
    relatedFound := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2008Du9140
