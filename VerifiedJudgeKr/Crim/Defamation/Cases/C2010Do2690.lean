import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2012-05-09 선고 2010도2690 (업무방해·명예훼손·자격모용사 문서작성·자격 모용작성 사문서 행사)

원문: precedent-kr `형사/대법원/대법원_2012-05-09_2010도2690.md` (sha256 `e8d4b171410c8aea…`).
문장 대장: `docs/defamation/ledger/2010도2690.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2010Do2690

namespace I1

/-!
## 쟁점 2010도2690-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s20] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 조합원 배포·허위·인식은 있으나 특정·명예훼손성·공개성 외 고의와 위법성 요건(제20조)을 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "조합원들에게 배포한 행위" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "허위의 사실을 적시, 유포하여" -/
  a1 : w.falsityProven
  /-- [s16] 원문: "더 인하하는 것이 불가능함을 피고인들이 미필적으로라도 인식하고 있었음에도" -/
  a2 : w.knewFalse
  /-- [s18] 원문: "진실이라고 믿을만한 상당한 이유도 없어서" -/
  a3 : ¬ w.beliefReason

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    falsityProven := True
    knewFalse := True
    beliefReason := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2010Do2690
