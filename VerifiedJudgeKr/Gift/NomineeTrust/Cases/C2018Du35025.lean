import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2018-06-28 선고 2018두35025 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-06-28_2018두35025.md` (sha256 `4ec3f227065e322b…`).
문장 대장: `docs/gift45/ledger/2018두35025.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2018Du35025

namespace I2

/-!
## 쟁점 2018두35025-2 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s19] 원문: "원심의 위와 같은 판단은 앞서 본 법리에 기초한 것으로서, 구 국제조세조정법 제21조에 관한 법리오해 등 상고이유 주장과 같은 잘못은 없다"

**미증명** (rule_gap): 법원은 구 국제조세조정법 제21조 제3항이 명의신탁 증여의제 규정을 준용하지 않으므로 같은 조 제1항으로 명의신탁에 증여세를 부과할 수 없다고 했다(s15~s19). 규칙은 국제조세조정법의 준용 범위를 담고 있지 않다(rules_notes '가져오지 않은 것'). 명의신탁된 재산, 명의개서 등 본문 요건에 관한 인정사실도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C2018Du35025
