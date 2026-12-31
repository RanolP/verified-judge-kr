import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2003-05-30 선고 2001다10748 (추심금)

원문: precedent-kr `민사/대법원/대법원_2003-05-30_2001다10748.md` (sha256 `dd74c5d6562c6201…`).
문장 대장: `docs/seiz246/ledger/2001다10748.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2001Da10748

namespace I1

/-!
## 쟁점 2001다10748-1 — 검증용(사후 검증)

법원의 결론: 경합한 각 압류의 효력은 그 앞뒤에 발생한 계속적 수입채권 전부에 미친다
[s11] 원문: "그 압류 또는 가압류의 효력은 원칙적으로 이 사건 압류 전에 발생한 운송수입금은 물론 이 사건 압류 후에 발생한 운송수입금에도 미친다고 할 것인데"

이 판결이 스스로 세운 법리로 증명함: periodic_reach
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "위 결정정본이 1998. 9. 12. 피고에게 송달되었는데" -/
  f1 : w.servedOn = some 19980912
  /-- [s7] 원문: "999,197,680원에 이를 때까지의 채권에 대한 채권압류 및 추심명령" -/
  f2 : w.seized = some 999197680
  /-- [s7] 원문: "채권압류 및 추심명령(이하 '이 사건 압류 및 추심명령'이라 한다)을 받았고" -/
  f3 : w.order = some .collect
  /-- [s7] 원문: "범진여객의 피고에 대한 버스운송수입금(버스카드 사용에 따른 수입금 및 버스표 교환대금" -/
  f4 : w.periodicIncome = some true
  /-- [s11] 원문: "이 사건 압류시까지 발생한 운송수입금 총액 자체가 이 사건 압류보다 먼저 이루어진 다른 채권자의 압류 또는 가압류 금액과 이 사건 압류금액의 합계에 미달함이 분명한" -/
  f5 : w.sumExceeds = some true
  /-- [s11] 원문: "그 효력이 미치는 채권의 발생시기를 특별히 제한하여 명시한 것으로 보이지 아니하므로" -/
  f6 : w.periodLimited = some false

theorem holding (w : World) (hf : Findings w) : SeizuresReachAll w := by
  exact ⟨hf.f4, hf.f5, hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    servedOn := some 19980912
    seized := some 999197680
    order := some .collect
    periodicIncome := some true
    sumExceeds := some true
    periodLimited := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2001Da10748
