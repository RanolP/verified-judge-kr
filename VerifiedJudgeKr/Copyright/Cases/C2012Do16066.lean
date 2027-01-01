import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2014-12-11 선고 2012도16066 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2014-12-11_2012도16066.md` (sha256 `f156ff6a6a80fdc3…`).
문장 대장: `docs/copyright/ledger/2012도16066.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2012Do16066

namespace I1

/-!
## 쟁점 2012도16066-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s17] 원문: "저작재산권 침해행위에는 해당하지 아니한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: joint_author_use, joint_creation, successive_joint_intent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고인은 자신이 작성한 연극 ‘○○엄마’의 초벌대본이 고소인에 의하여 수정·보완되어 새로운 창작성이 부여되는 것을 용인하였고" -/
  f1 : w.draftAuthorAcceptedRevision
  /-- [s12] 원문: "고소인도 피고인과 별개의 연극대본을 작성할 의도가 아니라 피고인이 작성한 초벌대본을 기초로 이를 수정·보완하여 보다 완성도 높은 연극대본을 만들기 위하여 최종대본(이하 ‘이 사건 저작물’이라고 한다)의 작성 작업에 참여한 점" -/
  f2 : w.reviserMeantToFinishDraft
  /-- [s12] 원문: "연극의 중요한 특징적 요소가 된 새로운 캐릭터·장면 및 대사 등을 상당부분 창작한 점" -/
  f3 : w.reviserWroteScenesAndLines

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "피고인과 고소인이 창작한 부분을 분리하여 이용할 수 없는 단일한 저작물이 된 점" -/
  a1 : w.contributionsInseparable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ a, NotInfringes w a := by
  exact fun _ => .jointAuthor (.jointCreation (.successive hf.f1 hf.f2) hf.f3 ha.a1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    draftAuthorAcceptedRevision := True
    reviserMeantToFinishDraft := True
    reviserWroteScenesAndLines := True
    contributionsInseparable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2012Do16066
