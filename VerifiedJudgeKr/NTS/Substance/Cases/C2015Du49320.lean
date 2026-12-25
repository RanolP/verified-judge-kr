import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2017-04-07 선고 2015두49320 (관세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-04-07_2015두49320.md` (sha256 `435db44752c91046…`).
문장 대장: `docs/nts14/ledger/2015두49320.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2015Du49320

namespace I1

/-!
## 쟁점 2015두49320-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s18] 원문: "수출입거래의 당사자는 원고로 봄이 타당하고"

**미증명** (rule_gap): 원고가 독립한 구매자인지 판매대리인인지가 다툼이다. 법리는 계약당사자·가격결정·위험부담·회피목적을 "종합"하라고만 해 규칙으로 환원되지 않고, "당사자는 원고" 판단은 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고 명의로 국내 구매자들과 이 사건 물품 판매계약을 체결함으로써" -/
  f1 : .holder ∈ w.titled
  /-- [s19] 원문: "계약상 책임을 이행하였다" -/
  f2 : .holder ∈ w.operated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    operated := [.holder] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2015Du49320
