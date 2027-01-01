import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2003-04-25 선고 2002도6762 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2003-04-25_2002도6762.md` (sha256 `8c968e5de4db1dc1…`).
문장 대장: `docs/dui44/ledger/2002도6762.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2002Do6762

namespace I1

/-!
## 쟁점 2002도6762-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s10] 원문: "도로교통법위반(음주운전)의 점에 대하여 무죄를 선고한 결론은 정당하므로"

이 판결이 스스로 세운 법리로 증명함: retro_margin
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "피고인이 2002. 5. 15. 02:20경 혈중알코올농도 0.066%의 술에 취한 상태에서 승용차를 운전하였다는 점" -/
  f1 : w.actDate = some 20020515
  /-- [s6] 원문: "사후에 호흡측정기로 측정한 피고인의 혈중알코올농도 0.007%에 피고인에게 가장 유리한 시간당 감소치인 0.008%를 적용하면" -/
  f2 : w.bac = some (.retro 7)
  /-- [s6] 원문: "0.0503%(0.007% + 0.008% × 325/60)로 추정되어" -/
  f3 : w.sinceDrive = some 325

theorem holding (w : World) (hf : Findings w) : ¬ DrunkDriving w := by
  refine not_drunk_of_std05 w (by simp [Std03, byVersion, hf.f1]) (not_bacAtLeast w 50 _ hf.f2 ?_)
  exact fun p => p.2.1 ⟨325, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20020515
    bac := some (.retro 7)
    sinceDrive := some 325 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2002Do6762
