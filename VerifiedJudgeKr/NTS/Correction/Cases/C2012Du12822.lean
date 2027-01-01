import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2014-06-26 선고 2012두12822 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-06-26_2012두12822.md` (sha256 `750a37b5719bb1c9…`).
문장 대장: `docs/nts22/ledger/2012두12822.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2012Du12822

namespace I1

/-!
## 쟁점 2012두12822-1 — 보정용

법원의 결론: 납세자의 주장을 받아들인다
[s22] 원문: "이 사건 당초 처분에 의하여 부과된 세액에 대해서도 그 위법을 주장하여 취소를 구할 수 있다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: claim_period_kept, open_original
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "2008. 9. 1.자 이 사건 당초 처분" -/
  f1 : w.originalOn = some 20080901
  /-- [s20] 원문: "불복기간 안에 이의신청, 심판청구 등의 절차를 밟지 않음" -/
  f2 : w.appealedOriginal = some false
  /-- [s22] 원문: "2009. 4. 8. 이 사건 증액경정처분" -/
  f3 : w.increaseOn = some 20090408
  /-- [s22] 원문: "법정신고기한으로부터 3년의 경정청구기간이 경과하기 전인 2009. 4. 8." -/
  f4 : w.increaseWithinThreeYears = some true
  /-- [s22] 원문: "원고들을 포함한 망 소외 1의 공동상속인들이 최초 신고 및 수정신고한 과세표준 및 세액을 그대로 부과한 처분" -/
  f5 : w.returnFiled = some true
  /-- [s22] 원문: "이 사건 당초 처분은 원고들을 포함한 망 소외 1의 공동상속인들이 최초 신고 및 수정신고한 과세표준 및 세액을 그대로 부과한 처분" -/
  f6 : w.originalForm = some .assessment

theorem holding (w : World) (hf : Findings w) : OriginalCancellable w := by
  exact .claim (.withinThreeYears 20090408 hf.f3 (by decide) hf.f6 hf.f5 hf.f4)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    originalForm := some .assessment
    originalOn := some 20080901
    appealedOriginal := some false
    increaseOn := some 20090408
    increaseWithinThreeYears := some true
    returnFiled := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C2012Du12822
