import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2011-01-13 선고 2008두4770 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-13_2008두4770.md` (sha256 `2e534c6230f03723…`).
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

**미증명** (no_facts): 판결문에 과세관청(피고)이 이 사건 주식을 어떤 방법으로 평가했는지 말하는 구절이 없다. s13은 원심이 스스로 법 제63조 제1항 제1호 (가)목·제3항에 따라 시가를 4,760원으로 산정하고 처분이 적법하다고 판단했다는 내용뿐이어서 w.method와 suppApplied(피고의 평가가 법령대로였다)를 전제로 둘 수 없다. 상장주식이어서 법 제63조 제1항 제1호 (가)목의 평가액을 시가로 본다는 점(DeemedMarket w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s13] 원문: "상장주식이자 이 사건 회사의 최대주주의 주식인 이 사건 주식" -/
  f2 : w.asset = .listedShare
  /-- [s13] 원문: "2002. 5. 13. 특수관계자인 원고의 동생 소외 2에게 이 사건 회사의 주식 508,000주(2%, 이하 ‘이 사건 주식’이라 한다)를 신고대량매매를 통하여 당일의 이 사건 주식의 1주당 증권거래소 시가(始價)인 3,450원(이하 ‘이 사건 양도가격’이라 한다)에 양도한 사실" -/
  f3 : w.baseDate = 20020513

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : DeemedMarket w := by
  refine ⟨?_, hf.f2⟩
  simp [NewLaw, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    asset := .listedShare
    baseDate := 20020513 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2008Du4770
