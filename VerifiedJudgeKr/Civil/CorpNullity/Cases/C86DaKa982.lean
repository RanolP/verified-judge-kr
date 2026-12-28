import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 1987-05-26 선고 86다카982 (주권인도등)

원문: precedent-kr `민사/대법원/대법원_1987-05-26_86다카982.md` (sha256 `11ed0c82cdec5937…`).
문장 대장: `docs/corpnull429/ledger/86다카982.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C86DaKa982

namespace I1

/-!
## 쟁점 86다카982-1 — 검증용(사후 검증)

법원의 결론: 주권발행 전 주식 양도가 회사에 효력이 없다
[s21] 원문: "위 소외 회사에 대하여 주주로 볼 수 없는 피고 이원진과 소외 장상우에게 교부하였고"

**미증명** (no_facts): 효력이 없다는 결론에는 6월 경과 단서가 적용되지 않는 양도라는 점이 필요하다. 규칙은 1984. 9. 1. 전에 주권이 발행되어 양수인이 아닌 사람에게 교부되었을 때만 단서를 뺀다. 이 판결은 1980. 6.경 작성된 문서가 주주에게 교부되지 않아 회사의 주권이라고 할 수 없다고 했고, 그 뒤 1984. 9. 1.까지 주권이 발행되었는지는 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그들 소유의 주권발행전의 주식 4,400주" -/
  f1 : w.certIssued = some false
  /-- [s10] 원문: "1980.2.6 그들 소유의 주권발행전의 주식 4,400주를 피고 김윤찬에게 매도하고" -/
  f2 : w.transferOn = some 19800206
  /-- [s10] 원문: "주권발행전의 주식 4,400주를 피고 김윤찬에게 매도하고" -/
  f3 : w.transferMade = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    certIssued := some false
    transferOn := some 19800206
    transferMade := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C86DaKa982
