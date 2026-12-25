import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2020-06-18 선고 2016두43411 (양도소득세등경정거부처분취소[특수관계인 사이의 상장주식 양도로 인한 양도소득세 산정과 관련하여 양도대상 상장주식의 시가를 상속세 및 증여세법을 준용하여 산정하도록 한 소득세법 시행령 규정의 효력이 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2020-06-18_2016두43411.md` (sha256 `8ff5f93f0cc9fb87…`).
문장 대장: `docs/inh60/ledger/2016두43411.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2016Du43411

namespace I1

/-!
## 쟁점 2016두43411-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s88] 원문: "거기에 상고이유 주장과 같은 양도소득에 관한 소득세법상 부당행위계산 부인 규정에서 말하는 ‘시가’에 대한 법리오해 등의 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: economic_rationality
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2011. 12. 31. 법률 제11130호로 개정되기 전의 것) 제35조 제1항, 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s10] 원문: "주권상장법인 조선내화 주식회사(이하 ‘조선내화’라 한다)의 발행주식 116,022주" -/
  f2 : w.asset = .listedShare
  /-- [s13] 원문: "제63조 제1항 제1호 (가)목 및 제3항을 적용하면" -/
  f3 : w.method = .supplementary
  /-- [s10] 원문: "원고는 2011. 10. 18. 형인 소외인에게" -/
  f4 : w.baseDate = 20111018
  /-- [s10] 원문: "2011. 10. 18. 형인 소외인에게 주권상장법인 조선내화 주식회사(이하 ‘조선내화’라 한다)의 발행주식 116,022주(이하 ‘이 사건 상장주식’이라 한다)를 시간외대량매매 방식으로 매도하면서 그 매매대금을 당일 한국거래소 최종 시세가액(이하 ‘한국거래소 최종 시세가액’을 줄여서 ‘종가’라 한다)인 1주당 65,500원 합계 7,599,441,000원(이하 ‘이 사건 매매대금’이라 한다)으로 정하였다" -/
  f5 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.date = some 20111018 ∧ e.amount = 7599441000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s87] 원문: "원고가 수정신고 당시 적용한 이 사건 상장주식의 ‘시가’가 타당하다고 판단한 것은 앞서 본 법리에 따른 것으로서 정당하다" -/
  a1 : w.suppApplied
  /-- [s90] 원문: "경제적 합리성을 무시한 비정상적인 거래에 해당" -/
  a2 : ¬ w.reasonableTrade

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w ∧ ¬ w.reasonableTrade := by
  refine ⟨?_, ha.a2⟩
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
    baseDate := 20111018
    evidence := [{ kind := .sale, amount := 7599441000, date := some 20111018, own := true }]
    suppApplied := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩⟩, ⟨trivial, fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2016Du43411
