import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2003-12-12 선고 2003다44615_44622 (공유물분할·소유권이전등기절차등)

원문: precedent-kr `민사/대법원/대법원_2003-12-12_2003다44615_44622.md` (sha256 `cc58e1b3985c2fed…`).
문장 대장: `docs/coown265/ledger/2003다44615_44622.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2003Da44615_44622

namespace I1

/-!
## 쟁점 2003다44615_44622-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s12] 원문: "항소를 제기한 피고들만을 당사자로 취급하여 심리판단한 원심의 조치는 민사소송법 제67조에 정하여진 필수적 공동소송의 심판에 관한 법령위반의 위법이 있고"

이 판결이 스스로 세운 법리로 증명함: partial_appeal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "공유물분할청구소송에서 공동소송인 중 항소를 제기한 피고들만을 당사자로 취급하여" -/
  f1 : w.partitionAction = some true
  /-- [s9] 원문: "피고(반소원고, 이하 '피고'라고 한다)들 중에서 피고들만이 항소를 제기하고, 제1심 공동피고(선정당사자) 37은 항소를 제기하지 아니하자" -/
  f2 : w.allAppealed = some false
  /-- [s9] 원문: "원고들과 피고들만을 당사자로 취급하여" -/
  f3 : w.nonAppellantsTried = some false

theorem holding (w : World) (hf : Findings w) : AppealTrialUnlawful w := by
  exact ⟨hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    partitionAction := some true
    allAppealed := some false
    nonAppellantsTried := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2003Da44615_44622
