import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2011-01-27 선고 2010두4421 (양도 소득세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-27_2010두4421.md` (sha256 `ad4f88979d0dcedf…`).
문장 대장: `docs/inh60/ledger/2010두4421.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2010Du4421

namespace I1

/-!
## 쟁점 2010두4421-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s39] 원문: "할증률을 가산한 금액이라고 판단한 것은 정당하고"

**미증명** (no_facts): Lawful w에는 과세관청이 보충적 평가방법으로 평가했다는 사실(w.method = .supplementary)과 그 방법을 법령대로 적용했다는 판단(w.suppApplied)이 필요한데, 판결문에는 과세관청이 처분에서 어떤 가액을 썼는지 말하는 구절이 없다. s36~s39는 원심이 시가를 그렇게 판단했다는 것이고, s58~s61은 법원이 그 방법으로 산정하면 얼마가 된다고 인정한 것일 뿐이다. 상장주식이어서 법 제63조 제1항 제1호 (가)목 평가액을 시가로 본다는 요건(DeemedMarket w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m6] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s55] 원문: "대성산업의 주식 489,710주를 시간외 대량매매를 통해 당일의 한국증권거래소 최종시세가액인 1주당 27,600원에 매각하였으며" -/
  f2 : w.asset = .listedShare

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : DeemedMarket w := by
  exact ⟨by simp [NewLaw, hf.f1], hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    asset := .listedShare }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2010Du4421
