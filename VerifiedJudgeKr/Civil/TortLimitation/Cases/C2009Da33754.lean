import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2012-04-13 선고 2009다33754 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2012-04-13_2009다33754.md` (sha256 `5094a9ea46227498…`).
원심: 부산고등법원 2009-04-22 선고 2008나15216, precedent-kr `민사/하급심/부산고등법원_2009-04-22_2008나15216.md` (sha256 `0a986c3e986476c4…`).
문장 대장: `docs/tort766/ledger/2009다33754.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2009Da33754

namespace I1

/-!
## 쟁점 2009다33754-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s12] 원문: "이 사건 불법행위일인 위 1977. 10. 12.부터 소멸시효가 진행한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: abducted_no_run, exercisable_start
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고를 상대로 그로 인한 국가배상청구권을 행사하는 것" -/
  f1 : w.basis = .tort
  /-- [s9] 원문: "피고 소속 군무원 소외 1" -/
  f2 : w.debtor = .state
  /-- [s12] 원문: "납북된 소외 2 본인" -/
  f3 : w.abductedSelf = true
  /-- [s9] 원문: "1977. 10. 12. 피고 소속 군무원 소외 1의 그 판시와 같은 직무수행 중의 불법행위로 인하여 소외 2가 납북된 사고가 발생한 사실" -/
  f4 : w.inNorth 19771012 = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이 사건 불법행위일인 위 1977. 10. 12." -/
  a1 : w.tortOn 19771012

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.abductedSpecial → NotRunFromTort w := by
  exact fun hs => ⟨19771012, ha.a1, not_runs_of_barred (.abducted hf.f1 hf.f2 hf.f3 hf.f4 hs)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    abductedSelf := true
    inNorth := fun _ => true
    tortOn := fun d => d = 19771012 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009다33754-2 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s17] 원문: "원심의 이러한 판단은 수긍할 수 있고"

**미증명** (other): 순환: 고유채권의 상고이유는 손해 및 가해자를 안 날(단기시효의 기산점)과 권리남용이다(s15~s20). 1977. 10. 13.경에 알았다는 원심의 인정(s16)을 knewOn의 전제로 받으면 Lapsed w는 날짜 계산만 남고, 권리남용 배척은 목표에 드러나지 않는다. 안 날을 사실에서 끌어내는 규칙은 없다. 소 제기일(2007. 11. 22.)은 원심 a107에서 옮겼다. 안 날 판단을 받았을 때 3년이 1980. 10. 14. 현재 지났다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고들 고유의 국가배상청구권" -/
  f1 : w.basis = .tort
  /-- [s9] 원문: "피고 소속 군무원 소외 1" -/
  f2 : w.debtor = .state
  /-- [원심 부산고등법원 2009-04-22 선고 2008나15216 · a107] 원문: "이 사건 소는 그 후인 2007. 11. 22. 제기되었으므로"
  상급심에서 파기·배척되지 않음: 대법원은 상속채권의 기산점에 관한 부분만 파기했고(s12, s13), 고유채권의 시효 완성 판단은 수긍했다(s17). 소 제기일은 다투어지지 않았다. -/
  f3 : w.claimDate = some 20071122

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고 1이 1977. 10. 13.경에 이 사건 불법행위로 인한 손해 및 가해자를 알았다고 인정한 다음" -/
  a1 : ∃ k, w.knewOn k ∧ k ≤ 19771013
  /-- [s19] 원문: "피고가 원고들의 채권행사를 곤란하게 하거나 그러한 조치가 불필요하다고 믿게 하는 행동을 하였다고 볼 증거는 없으며" -/
  a2 : ¬ w.obstructed
  /-- [s19] 원문: "원고들이 위 1980. 10. 14. 소멸시효기간이 도과할 때까지 객관적으로 그 권리를 행사할 수 없는 장애사유가 있었다고 보기도 어렵다" -/
  a3 : ∀ d, d ≤ 19801014 → ¬ w.barLiftedOn d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ShortRunOut w 19801014 := by
  obtain ⟨k, hk, hle⟩ := ha.a1
  exact ⟨hf.f1, k, hk, addYears_lt_of_le hle (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    knewOn := fun d => d = 19771013
    claimDate := some 20071122 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl⟩, ⟨⟨19771013, rfl, by decide⟩, fun h => h, fun _ _ h => h⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2009Da33754
