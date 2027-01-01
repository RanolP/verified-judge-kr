import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2021-04-29 선고 2020다206564 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2021-04-29_2020다206564.md` (sha256 `ea06a4e08ce50d46…`).
문장 대장: `docs/tort766/ledger/2020다206564.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2020Da206564

namespace I2

/-!
## 쟁점 2020다206564-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s32] 원문: "원고들의 청구에 관하여 단기소멸시효는 완성되지 않았다고 볼 수 있다"

이 판결이 스스로 세운 법리로 증명함: co_investigated
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "원고들은 2018. 5. 30. 이 사건 소를 제기하였다" -/
  f1 : w.claimDate = some 20180530
  /-- [s28] 원문: "2017. 12. 8. 위 판결이 확정되었다" -/
  f2 : w.coConvictClearedOn = some 20171208

theorem holding (w : World) (hf : Findings w) : ShortInTime w := by
  exact ⟨20180530, hf.f1, not_done_of_unknown (n := 20171208) (fun e he => .coInvestigated _ hf.f2 he) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20180530
    coConvictClearedOn := some 20171208 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2020Da206564
