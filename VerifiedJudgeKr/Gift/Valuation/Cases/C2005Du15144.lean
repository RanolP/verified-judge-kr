import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2006-03-23 선고 2005두15144 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-03-23_2005두15144.md` (sha256 `8850d5ce80ec5bc8…`).
문장 대장: `docs/inh60/ledger/2005두15144.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2005Du15144

namespace I1

/-!
## 쟁점 2005두15144-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s14] 원문: "이는 상속에 의하여 취득한 협회등록주식의 양도차익 산정에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법을 저지른 것이라 할 것이고"

**미증명** (rule_gap): 양도소득세 사건이다. 과세관청은 상속 취득 주식에 취득 당시 실지거래가액이 없다고 보아 소득세법 시행령에 따라 환산한 기준시가를 취득가액으로 삼았고(s8, s14), 대법원은 협회등록주식의 법 제63조 제1항 제1호 (가)목 평가액을 소득세법 시행령 제89조 제1항의 '취득 당시의 시가'로 볼 수 있다고 했다. 규칙의 Lawful은 상증세법상 시가 평가·보충적 평가의 적법만 다루고, 소득세법상 환산취득가액을 쓴 것이 위법하다는 법리와 '환산가액'이라는 평가방법 어휘가 없다. 상속개시일을 적은 구절도 없다. 법 제60조 제1항 후단으로 그 평가액을 시가로 보는 재산이라는 점(DeemedMarket w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(1999. 12. 28. 법률 제6048호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s14] 원문: "상속에 의하여 취득한 이 사건 주식" -/
  f2 : w.cause = .inheritance
  /-- [s14] 원문: "상속에 의하여 취득한 협회등록주식의 양도차익 산정에 관한 법리를 오해하여" -/
  f3 : w.asset = .listedShare

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : DeemedMarket w := by
  refine ⟨?_, hf.f3⟩
  simp [NewLaw, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    asset := .listedShare }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2005Du15144
