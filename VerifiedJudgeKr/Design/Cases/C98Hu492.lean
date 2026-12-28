import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1999-12-28 선고 98후492 (의장등록무효)

원문: precedent-kr `특허/대법원/대법원_1999-12-28_98후492.md` (sha256 `365044a74e216e9d…`).
문장 대장: `docs/design33/ledger/98후492.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C98Hu492

namespace I1

/-!
## 쟁점 98후492-1 — hold-out(사후 검증)

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s8] 원문: "원심의 위 사실인정과 판단은 정당하고"

**미증명** (vocab_gap): 순환: 등록의장이 인용의장 1과 유사하다는 평가(similar)를 받아야만 선다. 형태와 물품의 유사가 상고이유로 다툰 쟁점이다. 그 밖에 공보가 국내 것인지와 등록의장의 출원일(날짜)은 판결문에 적혀 있지 않고, 비밀유지 여부도 언급이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그 출원 전인 1991. 11. 5. 공개된 공개특허공보" -/
  f1 : w.priorBeforeFiling = some true
  /-- [s8] 원문: "공개특허공보사본의 도면 제3도에 표현된 의장" -/
  f2 : w.channel = some .printed
  /-- [s8] 원문: "1991. 11. 5. 공개된 공개특허공보" -/
  f3 : w.publiclyIssued = true
  /-- [s8] 원문: "1991. 11. 5. 공개된" -/
  f4 : w.priorDate = some 19911105
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.graceInvoked = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ GraceApplies w ∧ (w.priority = none → BeforeFiling w) ∧ ChannelCounts w ∧ Public w := by
  refine ⟨not_grace_of_not_raised w hf.f5, fun hp => ?_, ?_, Or.inr (Or.inr (Or.inl ⟨hf.f2, Or.inr hf.f3⟩))⟩
  · simp [BeforeFiling, hp, hf.f1]
  · simp only [ChannelCounts, hf.f2]
    exact Or.inr (Or.inr ⟨hf.f1, 19911105, hf.f4, by decide⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorBeforeFiling := some true
    channel := some .printed
    publiclyIssued := true
    priorDate := some 19911105 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C98Hu492
