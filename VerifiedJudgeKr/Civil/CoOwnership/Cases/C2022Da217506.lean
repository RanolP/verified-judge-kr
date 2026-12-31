import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2022-06-30 선고 2022다217506 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2022-06-30_2022다217506.md` (sha256 `fe9cb3e516847f86…`).
문장 대장: `docs/coown265/ledger/2022다217506.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2022Da217506

namespace I1

/-!
## 쟁점 2022다217506-1 — hold-out(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s19] 원문: "원심의 이러한 조치에는 민사소송법 제67조가 정하고 있는 필수적 공동소송에 관한 법리를 위반한 잘못이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 토지의 공유자 중 1인인 원고" -/
  f1 : w.claimantCoOwner = some true
  /-- [s8] 원문: "다른 공유자인 피고와 나머지 제1심 공동피고들을 상대로 공유물인 이 사건 토지의 분할을 구하는 이 사건 소를 제기하였다" -/
  f2 : w.partitionAction = some true
  /-- [s9] 원문: "이에 대하여 피고만이 항소를 제기하였다" -/
  f3 : w.allAppealed = some false
  /-- [s10] 원문: "나머지 제1심 공동피고들에 대한 공유물분할청구 부분에 대해서는 아무런 판단을 하지 않았다" -/
  f4 : w.nonAppellantsTried = some false

theorem holding (w : World) (hf : Findings w) : AppealTrialUnlawful w := by
  exact ⟨hf.f2, hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    partitionAction := some true
    allAppealed := some false
    nonAppellantsTried := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2022Da217506
