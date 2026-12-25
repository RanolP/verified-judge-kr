import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2011-01-13 선고 2008두4770 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-13_2008두4770.md` (sha256 `2e534c6230f03723…`).
원심: 서울고등법원 2008-02-19 선고 2007누21145, precedent-kr `세무/하급심/서울고등법원_2008-02-19_2007누21145.md` (sha256 `3434899c99e04a7d…`).
제1심: 서울행정법원 2007-07-13 선고 2006구단8177, precedent-kr `세무/하급심/서울행정법원_2007-07-13_2006구단8177.md` (sha256 `3055e92c1253fdfc…`).
문장 대장: `docs/inh60/ledger/2008두4770.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2008Du4770

namespace I1

/-!
## 쟁점 2008두4770-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s14] 원문: "이와 같은 원심의 판단은 정당하고, 거기에 상고이유에서 주장하는 양도소득의 부당행위계산에 있어 상장주식의 시가에 관한 법리오해 등의 위법이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s13] 원문: "상장주식이자 이 사건 회사의 최대주주의 주식인 이 사건 주식" -/
  f2 : w.asset = .listedShare
  /-- [s13] 원문: "2002. 5. 13. 특수관계자인 원고의 동생 소외 2에게 이 사건 회사의 주식 508,000주(2%, 이하 ‘이 사건 주식’이라 한다)를 신고대량매매를 통하여 당일의 이 사건 주식의 1주당 증권거래소 시가(始價)인 3,450원(이하 ‘이 사건 양도가격’이라 한다)에 양도한 사실" -/
  f3 : w.baseDate = 20020513
  /-- [제1심 서울행정법원 2007-07-13 선고 2006구단8177 · b16] 원문: "산정한 양도일인 평가기준일 전·후 2월간의 한국증권거래소 최종시세가액의 평균액 3,892원에 할증률 20%의 최대주주 할증가액을 가산한 4,760원이므로"
  상급심에서 파기·배척되지 않음: 처분의 경위(다툼 없는 사실). 상고이유는 상장주식의 시가를 무엇으로 볼지를 다투었고 과세관청이 어떤 방법으로 산정했는지는 다투지 않았다(s14). -/
  f4 : w.method = .supplementary

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [제1심 서울행정법원 2007-07-13 선고 2006구단8177 · b53] 원문: "양도일 전·후 2월간의 한국증권거래소 최종시세가액의 평균액 3,892원에 할증률 20%의 최대주주 할증가액을 가산한 4,760원이라고 의제하고"
  상급심이 수긍함: [s14] "이와 같은 원심의 판단은 정당하고" -/
  a1 : w.suppApplied
  /-- [s13] 원문: "경제적 합리성을 무시한 비정상적인 거래에 해당" -/
  a2 : ¬ w.reasonableTrade

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w ∧ ¬ w.reasonableTrade := by
  refine ⟨?_, ha.a2⟩
  simp only [Lawful, hf.f4]
  exact ⟨Or.inr ⟨by simp [NewLaw, hf.f1], hf.f2⟩, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    asset := .listedShare
    baseDate := 20020513
    method := .supplementary
    suppApplied := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2008Du4770
