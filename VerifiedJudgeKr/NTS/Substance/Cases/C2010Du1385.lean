import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2015-09-10 선고 2010두1385 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-09-10_2010두1385.md` (sha256 `6d88ab56a84a208b…`).
문장 대장: `docs/nts14/ledger/2010두1385.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2010Du1385

namespace I1

/-!
## 쟁점 2010두1385-1 — 검증용(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s27] 원문: "증권거래세의 납세의무를 부담한다고 판단한 것은 위와 같은 규정과 법리에 따른 것으로서 정당하고"

**미증명** (rule_gap): 2단계 매매가 가장행위인지가 다툼이다. 가장행위 판단 하나가 곧 직접 매매·173억 원 과세표준이라는 결론이어서 전제로 받지 않는다. 중간거래인 계약서 작성 경위에서 가장행위를 끌어내는 규칙은 없고 금액 사실은 어휘에 없다. 같은 판결의 양도소득세 부분(횡령금 미실현, 파기)은 이 쟁점의 결론에 넣지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "일체의 권한을 위임하였다" -/
  f1 : .third ∈ w.managed
  /-- [s13] 원문: "대금 합계 173억 원을 모두 지급받은" -/
  f2 : .third ∈ w.received
  /-- [s11] 원문: "원고 소유의 신세기통신 주식" -/
  f3 : .holder ∈ w.titled
  /-- [s11] 원문: "1999. 12. 17." -/
  f4 : w.date = some 19991217

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    managed := [.third],
    received := [.third],
    titled := [.holder],
    date := some 19991217 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2010Du1385
