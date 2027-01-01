import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2020-04-09 선고 2018두57490 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-04-09_2018두57490.md` (sha256 `8fc44a63c7609fbd…`).
문장 대장: `docs/nts22/ledger/2018두57490.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2018Du57490

namespace I1

/-!
## 쟁점 2018두57490-1 — 검증용(사후 검증)

법원의 결론: 납세자의 주장을 배척한다
[s42] 원문: "268,623,126원을 초과하는 2,163,309,945원 부분은 존재하지 아니하는 처분에 관한 것이거나 이미 불가쟁력이 발생하여 확정된 세액의 취소를 구하는 것으로 부적법하다"

이 판결이 스스로 세운 법리로 증명함: closed_original, net_increase
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "2010. 12. 15.자 3차 경정처분" -/
  f1 : w.originalForm = some .assessment
  /-- [s39] 원문: "경정처분일인 2010. 12. 15." -/
  f2 : w.originalOn = some 20101215
  /-- [s39] 원문: "90일 이내에 이의신청, 심사청구 등 전심절차를 거치지 않았다" -/
  f3 : w.appealedOriginal = some false
  /-- [s37] 원문: "2012. 3. 2.자 6차 경정처분" -/
  f4 : w.increaseOn = some 20120302
  /-- [s37] 원문: "법정신고기한으로부터 3년이 경과한 뒤에 이루어진 2010. 12. 15.자 3차 경정처분" -/
  f5 : w.increaseWithinThreeYears = some false
  /-- [s40] 원문: "원고가 취소를 구하고 있는 2006년 법인세 본세 부과처분 2,431,933,071원" -/
  f8 : w.suitAmount = some 2431933071
  /-- [s38] 원문: "실제 268,623,126원(= 2,431,933,071원 - 2,163,309,945원)만 증액된 것이다" -/
  f9 : w.netIncrease = some 268623126

theorem holding (w : World) (hf : Findings w) : ExcessOverNetBarred w := by
  exact ⟨OriginalClosed.assessed 20101215 20120302 hf.f1 hf.f3 hf.f2 hf.f4 (by decide) hf.f5 (by decide),
    2431933071, 268623126, hf.f8, hf.f9, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    originalForm := some .assessment
    originalOn := some 20101215
    appealedOriginal := some false
    increaseOn := some 20120302
    increaseWithinThreeYears := some false
    suitAmount := some 2431933071
    netIncrease := some 268623126 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018두57490-2 — 검증용(사후 검증)

법원의 결론: 납세자의 주장을 배척한다
[s48] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 가산세 부분은 원심 판단(s47)과 수긍(s48)만 있고 가산세의 경정 내역이 판결문에 없다. 빠진 사실: 앞선 경정의 가산세액과 그 고지일, 불복 여부, 6,522,259,004원의 산출 근거. 수긍된 원심 평가(s47 "존재하지 아니하는 처분…불가쟁력")는 이 쟁점의 결론 그 자체라 판단 전제로 받지 않는다.
-/

end I2

end VJK.NTS.Correction.Cases.C2018Du57490
