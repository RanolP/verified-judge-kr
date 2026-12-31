import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 부산지방법원 2015-08-05 선고 2014라453 (가처분취소결정에대한즉시항고)

원문: precedent-kr `민사/하급심/부산지방법원_2015-08-05_2014라453.md` (sha256 `16c3c27789e39a45…`).
문장 대장: `docs/prov288/ledger/2014라453.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2014Ra453

namespace I1

/-!
## 쟁점 2014라453-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 없다
[s17] 원문: "달리 이 사건 가처분결정을 취소할 만한 사정변경을 인정할 자료가 없다"

**미증명** (rule_gap): [순환] 결론은 본집행을 하지 못할 장애사유가 있었다는 판단(s17)에 달려 있는데 바로 그 점이 다툼이다. w.obstacle을 전제로 받지 않으면 규칙에서 부정 결론이 나오지 않는다. 농지취득자격증명을 받지 못한 것을 장애로 보는 규칙은 근거가 이 결정의 적용 문장(s17)뿐이고, 84다카2331은 채권자가 정당한 이유 없이 게을리한 때를 빼는데 그 점의 인정이 없어 쓰지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "그 보전의 필요성이 소멸되었다는 이유로 이 사건 가처분결정을 취소하는 결정(제1심 결정)을 하였다" -/
  f1 : w.ground = some .changed
  /-- [s17] 원문: "본안소송에서 위 화해권고결정이 확정된 후 피신청인이 아직까지 그 본집행을 하지 아니한 것" -/
  f2 : w.circumstance = some .titleUnused

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : CancelGround w ↔ ¬ w.obstacle := by
  simp only [CancelGround, Changed, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .titleUnused }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2014Ra453
