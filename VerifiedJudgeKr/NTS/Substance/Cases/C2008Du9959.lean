import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2011-05-26 선고 2008두9959 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-05-26_2008두9959.md` (sha256 `28aa8d0a61008942…`).
문장 대장: `docs/nts14/ledger/2008두9959.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2008Du9959

namespace I1

/-!
## 쟁점 2008두9959-1 — 보정용

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s13] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): 중계무역 형식이 실질은 자금차입인지가 다툼이다. 조건 일괄 제안·손실 거래 같은 사실에서 거래의 실질을 끌어내는 일반 법리가 없고, "가장하여 ... 자금차입"이라는 원심 판단은 결론 자체다. 대금지급기간·손익 사실은 어휘에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "중계무역 형식의 거래(이하 ‘이 사건 거래’라 한다)를 한" -/
  f1 : .holder ∈ w.titled
  /-- [s11] 원문: "해외수출자 측에서 원고에게 매입처, 매출처, 매출채권 할인처, 차입금, 이자 등 거래의 모든 조건을 일괄 제안한" -/
  f2 : .third ∈ w.managed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    managed := [.third] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2008Du9959
