import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1998-10-13 선고 97누5930 (납세의무자지정결정취소)

원문: precedent-kr `세무/대법원/대법원_1998-10-13_97누5930.md` (sha256 `b1c4c4b2ba374fad…`).
문장 대장: `docs/nts39/ledger/97누5930.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C97Nu5930

namespace I1

/-!
## 쟁점 97누5930-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "위 원고가 구체적으로 어떻게 하여 소외 회사의 경영을 사실상 지배하였는지에 관하여 밝혀 본 다음 위 원고가 제2차 납세의무자에 해당하는지 여부를 판단하여야 할 것임에도"

**미증명** (court_undetermined): 법원은 원고 1이 18.18% 주주로 등재되어 있고 나머지 원고들과 함께 회사를 경영해 왔다는 사실만으로는 (나)목의 '법인의 경영을 사실상 지배하는 자'에 해당한다고 단정하기 어렵다고 하여, 원고 1이 제2차 납세의무자인지를 정하지 않고 심리미진으로 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고 1이 소외 회사의 총발행주식의 18.18%를 소유한 주주로 주주명부상 등재되어 있고" -/
  f1 : w.role = .shareholder
  /-- [s11] 원문: "원고 1이 소외 회사의 총발행주식의 18.18%를 소유한 주주로 주주명부상 등재되어 있고" -/
  f2 : ({ rel := .self, bp := 1818, status := .registered } : Holder) ∈ w.holders
  /-- [s9] 원문: "주주명부상 총발행주식 22,000주 중 원고 2가 8,000주(36.36%), 원고 2의 아버지인 원고 1" -/
  f3 : ({ rel := .blood 1, bp := 3636, status := .registered } : Holder) ∈ w.holders
  /-- [s9] 원문: "원고 2의 동생인 원고 3이 각 4,000주(각 18.18%)를 각 소유한 것으로 등재되어 있는" -/
  f4 : ({ rel := .other, bp := 1818, status := .registered } : Holder) ∈ w.holders
  /-- [s9] 원문: "각 소유한 것으로 등재되어 있는 비상장법인으로서" -/
  f5 : w.listing = .unlisted

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 1818, status := .registered }, { rel := .blood 1, bp := 3636, status := .registered }, { rel := .other, bp := 1818, status := .registered }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C97Nu5930
