import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1993-05-11 선고 93누1053 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-05-11_93누1053.md` (sha256 `c86350c980fc836b…`).
문장 대장: `docs/vat3/ledger/93누1053.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C93Nu1053

namespace I1

/-!
## 쟁점 93누1053-1 — hold-out(사후 검증)

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s9] 원문: "원고는 부가가치세법상의 부동산매매업의 일환으로 이 사건 대지와 그 지상 신축건물을 양도하였다고 할 것이므로"

**미증명** (rule_gap): 6년간 7회와 이 사건, 이후의 유사 거래라는 사실은 있으나 과세기간별 취득·판매 횟수, 사업상 목적, 사업형태 구절이 없다. 반복 횟수에서 계속적 의사를 끌어내는 규칙이 조문·법리에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1개월여만에 이 사건 대지와 함께 양도하였을" -/
  f1 : w.supplier = some .subject
  /-- [s9] 원문: "지하 1층, 지상 4층의 근린생활시설 및 주택 1동을 신축한" -/
  f2 : w.realEstate = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    realEstate := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C93Nu1053
