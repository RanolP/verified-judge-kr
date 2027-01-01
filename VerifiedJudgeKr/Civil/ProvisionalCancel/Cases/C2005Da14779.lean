import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2005-05-27 선고 2005다14779 (가처분취소)

원문: precedent-kr `민사/대법원/대법원_2005-05-27_2005다14779.md` (sha256 `4ebe7e125c49500e…`).
문장 대장: `docs/prov288/ledger/2005다14779.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2005Da14779

namespace I1

/-!
## 쟁점 2005다14779-1 — 보정용

법원의 결론: 취소를 구할 이익이 없다
[s19] 원문: "신청인의 이 사건 가처분결정 취소신청은 신청의 이익이 없어 부적법하고"

이 판결이 스스로 세운 법리로 증명함: achieved
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피신청인이 2003. 4. 4. 이 사건 가처분결정에 터잡아 이 사건 토지 전부에 관하여 피신청인 앞으로 소유권이전등기를 마친 사실" -/
  f1 : ∃ excess, w.stage = some (.registered true excess)

theorem holding (w : World) (hf : Findings w) : NoInterest w := by
  obtain ⟨x, h⟩ := hf.f1
  simp [NoInterest, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    stage := some (.registered true true) }

theorem consistent : Findings model := by
  exact ⟨⟨true, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2005Da14779
