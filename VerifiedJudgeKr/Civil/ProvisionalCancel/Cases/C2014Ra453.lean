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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "그 보전의 필요성이 소멸되었다는 이유로 이 사건 가처분결정을 취소하는 결정(제1심 결정)을 하였다" -/
  f1 : w.ground = some .changed
  /-- [s17] 원문: "그 결정이 2004. 2. 26. 확정되긴 하였으나, 피신청인이 농지취득자격증명을 발급받지 못하여" -/
  f2 : w.circumstance = some .titleNoCertificate

theorem holding (w : World) (hf : Findings w) : ¬ w.abandoned → ¬ CancelGround w := by
  intro ha h
  simp only [CancelGround, hf.f1, Changed, hf.f2] at h
  exact ha h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .titleNoCertificate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2014Ra453
