import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2011-01-13 선고 2008두9140 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-13_2008두9140.md` (sha256 `c50b3cf6618cebcf…`).
문장 대장: `docs/inh60/ledger/2008두9140.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2008Du9140

namespace I1

/-!
## 쟁점 2008두9140-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s38] 원문: "그와 같이 한 피고의 이 사건 처분은 적법하다"

이 판결이 스스로 세운 법리로 증명함: listed_deemed_market
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m7] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s35] 원문: "주식회사 로커스홀딩스의 주식 중 원고 소유의 이 사건 주식을 장외거래를 통하여 거래일 직전일의 협회중개시장 종가인 9,900원에 양도한 사실" -/
  f2 : w.asset = .listedShare
  /-- [s38] 원문: "제63조 제3항에 따라 산정한 양도일 이전·이후 각 2월간에 공표된 매일의 증권업협회 기준가격의 평균액 9,949원에 할증률 20%의 최대주주 할증가액을 가산한 11,938원이라고 보고" -/
  f3 : w.method = .supplementary
  /-- [s35] 원문: "원고는 2001. 7. 31. 특수관계자인 주식회사 로커스(이하 ‘로커스’라 한다)에게, 원고가 최대주주인 주식회사 로커스홀딩스의 주식 중 원고 소유의 이 사건 주식을 장외거래를 통하여 거래일 직전일의 협회중개시장 종가인 9,900원에 양도한 사실" -/
  f4 : w.baseDate = 20010731

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s38] 원문: "이 사건 주식의 1주당 시가는 양도일 이전·이후 각 2월간에 공표된 매일의 증권업협회 기준가격의 평균액 9,949원에 할증률 20%의 최대주주 할증가액을 가산한 11,938원이 된다고 할 것이므로" -/
  a1 : w.suppApplied

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w := by
  simp only [Lawful, hf.f3]
  refine ⟨Or.inr ⟨?_, hf.f2⟩, ha.a1⟩
  simp [NewLaw, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    asset := .listedShare
    method := .supplementary
    baseDate := 20010731
    suppApplied := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2008Du9140
