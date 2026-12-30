import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 1996-06-25 선고 96다12726 (주주권확인)

원문: precedent-kr `민사/대법원/대법원_1996-06-25_96다12726.md` (sha256 `f443a78f9c6ee482…`).
문장 대장: `docs/corpnull429/ledger/96다12726.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C96Da12726

namespace I1

/-!
## 쟁점 96다12726-1 — 검증용(사후 검증)

법원의 결론: 주권발행 전 주식 양도가 회사에 효력이 있다
[s10] 원문: "나머지 2,000주가 피고 회사에게 적법하게 양도되었다고 본 원심의 판단은 정당하고"

**미증명** (no_facts): 회사 성립일이나 신주 납입기일, 6월이 지났다는 사실, 양도 당시 주권이 발행되지 않았다는 사실을 인정한 구절이 없다. 법원은 법리(s10 앞부분)를 적고 원심의 판단이 정당하다고만 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고 1은 1987. 6. 22. 그 보유주식 2,000주를 피고 회사에게 무상으로 양도한 사실" -/
  f1 : w.transferOn = some 19870622
  /-- [s7] 원문: "그 보유주식 2,000주를 피고 회사에게 무상으로 양도한 사실" -/
  f2 : w.transferMade = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferOn := some 19870622
    transferMade := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C96Da12726
