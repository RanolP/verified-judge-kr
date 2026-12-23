import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1986-11-11 선고 86누180 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-11-11_86누180.md` (sha256 `936c44a075dd91fb…`).
문장 대장: `docs/pit96/ledger/86누180.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C86Nu180

namespace I1

/-!
## 쟁점 86누180-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "원심으로서는 위 서류가 과연 피고가 보관하고 있는지의 여부와 그 기재내용이 신빙할 수 있는지의 여부를 따져 본 다음에 위 시행령 조문에 해당되는 여부를 판단하여야 한다 할 것이다"

**미증명** (court_undetermined): 대법원은 원고가 설명서에서 지적한 피고 보관 서류의 존재와 신빙성을 원심이 따져보지 않았다는 이유(법리오해·심리미진)로 파기환송했다. 구 시행령 제170조 제4항 제3호에 해당하는지(증빙으로 실지취득가액이 확인되는지, w.filingConfirmed)는 결론을 내지 않았다. 양도일과 적용 법령의 개정 표기도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "기준시가에 의한 양도가액과 취득가액에 의하여 양도차익을 계산한 피고의 부과처분" -/
  f1 : w.assessed = .standard
  /-- [s12] 원문: "원고는 그 설시의 부동산을 양도하고" -/
  f2 : w.asset = .realty
  /-- [s12] 원문: "그 양도차익예정신고를 함에 있어 원고가 소외 김영빈에게 금 170,000,000원에 대여하였다가 위 김영빈이 이를 변제하지 아니하여 1981.11.11 위 부동산을 위 금 170,000,000원에 취득하였고, 이를 소외 국영자에게 금 130,000,000원에 양도한 것이라고 거래내용을 설명하면서" -/
  f3 : w.prelim = .actual
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.transferDate = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .standard
    prelim := .actual }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C86Nu180
