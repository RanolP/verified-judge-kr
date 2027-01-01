import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2005-07-28 선고 2005도3904 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2005-07-28_2005도3904.md` (sha256 `e36823fd74e13369…`).
문장 대장: `docs/dui44/ledger/2005도3904.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2005Do3904

namespace I1

/-!
## 쟁점 2005도3904-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s10] 원문: "원심이 피고인의 운전 당시 혈중 알코올농도가 0.05%를 상회한다고 판단한 것은 심리를 다하지 아니하여 사실을 오인하였거나 도로교통법 제41조 소정의 술에 취한 상태에 관한 법리를 오해함으로써 판결 결과에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: retro_margin
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "승용차를 운전하던 중 경찰의 요구로 2003. 12. 11. 15:07경 음주측정기에 의하여 혈중 알코올농도를 측정한 결과" -/
  f1 : w.actDate = some 20031211
  /-- [m1] 원문: "제107조의2" -/
  f2 : w.penalty = some .art107_2
  /-- [s6] 원문: "승용차를 운전하던 중" -/
  f3 : w.vehicle = some .automobile
  /-- [s6] 원문: "승용차를 운전하던 중" -/
  f4 : w.operation = some .drove
  /-- [s6] 원문: "혈액을 채취하여 혈중 알코올농도를 측정한 결과 그 수치가 0.047%이었던 사실" -/
  f5 : ∃ b, w.bac = some (.withOther (.retro 47) b)
  /-- [s6] 원문: "적어도 0.051%{= 0.047 + (0.008 × 30/60)}가 된다" -/
  f6 : w.sinceDrive = some 30

theorem holding (w : World) (hf : Findings w) : ¬ w.otherOk → ¬ DrunkDriving w := by
  intro hn
  obtain ⟨b, hb⟩ := hf.f5
  refine not_drunk_of_std05 w (by simp [Std03, byVersion, hf.f1]) ?_
  exact not_bacAtLeast_of_both w 50 b _ hb (fun p => p.2.1 ⟨30, hf.f6, by decide⟩) (fun p => hn p.2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20031211
    penalty := some .art107_2
    vehicle := some .automobile
    operation := some .drove
    bac := some (.withOther (.retro 47) 58)
    sinceDrive := some 30 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2005Do3904
