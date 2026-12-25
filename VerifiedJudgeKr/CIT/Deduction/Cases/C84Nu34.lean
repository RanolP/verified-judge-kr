import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1984-07-24 선고 84누34 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-07-24_84누34.md` (sha256 `978f060adf177b39…`).
문장 대장: `docs/cit19/ledger/84누34.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C84Nu34

namespace I1

/-!
## 쟁점 84누34-1 — hold-out(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s11] 원문: "그 과세처분에 의한 납부세액을 원고법인의 원판시사업년도 소득금액계산상 손금계산하여야 할 이유가 되지 아니하므로"

**미증명** (rule_gap): 납부한 법인세와 방위세의 손금불산입이 쟁점인데, 법인세는 구 법 제16조 제3호에 있으나 방위세의 손금불산입 근거 조문을 대조하지 못했고 판결도 조문을 들지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1977년도분 법인세와 방위세로 납부한 33,130,845원" -/
  f1 : w.ownCorpTax = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.ownCorpTax = true := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ownCorpTax := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C84Nu34
