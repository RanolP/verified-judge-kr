import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2014-05-29 선고 2014두2089 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-05-29_2014두2089.md` (sha256 `464155054f83eebf…`).
문장 대장: `docs/vat26/ledger/2014두2089.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2014Du2089

namespace I1

/-!
## 쟁점 2014두2089-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s12] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 직업소개와 인력공급을 가르는 법리의 기준은 '자기의 관리하에 있는 노동자'를 공급하는가인데, 원고가 근로자를 관리했다는 인정사실이 없다. 사업자등록 종목·임금 포함 수령 같은 정황만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "‘수수료와 임금을 포함한 금액’을 기재한 점" -/
  f1 : w.receivesWagesAndFee = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    receivesWagesAndFee := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2014Du2089
