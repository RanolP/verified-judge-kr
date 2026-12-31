import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1993-11-23 선고 92누13622 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-11-23_92누13622.md` (sha256 `1f1bf511286f61cf…`).
문장 대장: `docs/cit40/ledger/92누13622.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C92Nu13622

namespace I1

/-!
## 쟁점 92누13622-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다
[s18] 원문: "이와 같은 취지의 원심판단도 정당하다"

이 판결이 스스로 세운 법리로 증명함: creditPriceInterest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1987.8.1.부터 같은 해 12.31. 까지의 이자를 1987사업연도의 영업외 비용이라 하여 손금경리" -/
  f1 : w.item = Item.interestExpense
  /-- [s10] 원문: "그 부분에 대한 원고의 손금처리를 부인" -/
  f2 : w.disp = false
  /-- [s19] 원문: "이 사건 주식의 매매계약은 계약일인 1987. 7. 31.을 기준으로 한 한국감정원의 감정가액을 매매대금으로 확정하기로 한 것" -/
  f3 : w.priceTerm = some .appraisalAtContract
  /-- [s10] 원문: "거치기간과 분할상환기간을 통하여 일반은행의 일반대출이자율에 따른 이자를 지급하기로 하는 내용의 약정" -/
  f4 : w.separateInterest = true
  /-- [s10] 원문: "원고는 한국화학에게 지급한 1987.8.1.부터 같은 해 12.31. 까지의 이자를" -/
  f5 : w.interestPaidIn = true

theorem holding (w : World) (hf : Findings w) : StruckX w := by
  exact Or.inr ⟨hf.f2, Or.inr (.creditPriceInterest hf.f1 ⟨_, hf.f3⟩ hf.f4 hf.f5)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .interestExpense
    disp := false
    priceTerm := some .appraisalAtContract
    separateInterest := true
    interestPaidIn := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C92Nu13622
