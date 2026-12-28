import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울고등법원 2009-10-14 선고 2009나27270 (주주총회취소)

원문: precedent-kr `민사/하급심/서울고등법원_2009-10-14_2009나27270.md` (sha256 `24dcd43eca04ed0c…`).
문장 대장: `docs/corpnull429/ledger/2009나27270.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2009Na27270

namespace I1

/-!
## 쟁점 2009나27270-1 — hold-out(사후 검증)

법원의 결론: 회사에 대하여 주주권을 행사할 수 없다
[s82] 원문: "명의개서 전에는 피고에 대하여 자신들이 주주로서 의결권을 행사하여야 한다고 대항할 수 없다"

**미증명** (no_facts): 순환: 규칙(MayExercise)의 부정을 증명하려면 명의개서 청구가 부당하게 거절·지연되지 않았다는 전제가 있어야 하는데, 그 점이 바로 다툰 점이다. 원고는 회사가 명의개서를 부당하게 거절했다고 주장했고(s34), 법원은 양도인의 요청을 양수인의 청구로 볼 수 없다고 평가하고 양수인이 청구했다고 인정할 증거도 없다고 하여 배척했다(s69~s70). 명의개서 청구를 누가 했는지를 말하는 어휘가 없어 그 앞 단계의 사실(양도인이 2008. 2. 18. 통지하면서 변경을 요청함, s68)에서 끌어낼 수도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s82] 원문: "명의개서 전에는 피고에 대하여 자신들이 주주로서" -/
  f1 : w.onRegister = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    onRegister := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2009Na27270
