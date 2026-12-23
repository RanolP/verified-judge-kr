import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2002-05-17 선고 2000두7018 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-05-17_2000두7018.md` (sha256 `bf117482414dfa89…`).
문장 대장: `docs/acq10/ledger/2000두7018.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2000Du7018

namespace I1

/-!
## 쟁점 2000두7018-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s9] 원문: "같은 취지의 원심의 판단은 정당하고"

**미증명** (no_facts): 상고이유 제1점에 관한 판결문 문장은 법령과 일반 법리(s8: '…한 경우 … 볼 수는 없다')와 '같은 취지의 원심의 판단은 정당'(s9)뿐이다. 이 사건에서 처분이 어떤 공사비(호안축조·연료하역부두축조 공사비)를 과세표준에 넣었는지, 그 부지가 국가에 귀속되었는지, 법인장부로 공사비가 구분되는지를 인정사실로 말하는 문장이 없다. 원심이 처분을 위법하다고 본 것도 피고 상고 기각이라는 결과에서 알 수 있을 뿐이다. 법률의 구법 표기는 참조조문 [2](제104조 관련, 법률 제6312호)에만 있고 이 쟁점의 제111조에는 '지방세법'이라고만 적혀 있어 lawBefore는 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법시행령(2000. 12. 29. 대통령령 제17052호로 개정되기 전의 것) 제82조의3 제1항" -/
  f1 : w.decreeBefore = some 17052

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 17052 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2000Du7018
