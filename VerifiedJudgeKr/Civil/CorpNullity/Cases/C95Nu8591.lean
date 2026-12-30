import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 1995-09-26 선고 95누8591 (제2차납세의무부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-09-26_95누8591.md` (sha256 `63e274997ff719ca…`).
문장 대장: `docs/corpnull429/ledger/95누8591.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C95Nu8591

namespace I1

/-!
## 쟁점 95누8591-1 — 검증용(사후 검증)

법원의 결론: 주권발행 전 주식 양도가 회사에 효력이 있다
[s8] 원문: "원고 법인이 주권을 발행하지 아니한 채 주권을 발행하여 인도하라는 피고의 요구에 불응하고 있다고 하여 그와 같은 사유만으로는 위 법조항 소정의 법률에 의하여 주식의 양도가 제한된 때에 해당한다고 볼 수도 없으며"

**미증명** (vocab_gap): 실제로 있었던 양도가 아니라 앞으로 주식을 유효하게 양도할 수 있는지가 문제 되었다. 규칙의 sixPassed·sixPassedLater·transferOn은 모두 이미 한 양도를 말하므로, 국세 납부기한 종료일이 회사 성립일부터 6월이 경과한 뒤라는 인정(s9)을 옮길 자리가 없다. 회사 성립일도 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "주권을 발행하지 아니하고 있는 원고 법인" -/
  f1 : w.certIssued = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    certIssued := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C95Nu8591
