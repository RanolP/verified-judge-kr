import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2020-03-26 선고 2019다220526 (손해배상(국))

원문: precedent-kr `민사/대법원/대법원_2020-03-26_2019다220526.md` (sha256 `255a76251b3ef120…`).
문장 대장: `docs/tort766/ledger/2019다220526.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2019Da220526

namespace I4

/-!
## 쟁점 2019다220526-4 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s34] 원문: "원심의 이러한 판단에 상고이유 주장과 같이 단기소멸시효의 기산점 등에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: finding_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "이 사건 소는 2012. 8. 22. 제기되었다" -/
  f1 : w.claimDate = some 20120822
  /-- [s31] 원문: "진실규명결정통지서는 2009. 9. 8. 우편으로 발송되어 2009. 9. 11. 원고에게 도달하였다" -/
  f2 : w.findingNoticeOn = some 20090911

theorem holding (w : World) (hf : Findings w) : ShortInTime w := by
  exact ⟨20120822, hf.f1, not_done_of_unknown (n := 20090911) (fun e he => .findingNotice _ hf.f2 he) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20120822
    findingNoticeOn := some 20090911 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.TortLimitation.Cases.C2019Da220526
