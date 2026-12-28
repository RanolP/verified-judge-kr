import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1970-03-10 선고 70도128 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1970-03-10_70도128.md` (sha256 `7a65c0b9ec7f31d1…`).
문장 대장: `docs/mil88/ledger/70도128.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C70Do128

namespace I1

/-!
## 쟁점 70도128-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s12] 원문: "피고인에게 무죄를 선고한 조치에 소론이 지적하는 바와 같은 법리의 오해가 있었다고는 인정되지 않는바이다"

이 판결이 스스로 세운 법리로 증명함: illness_report
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "폐결핵에 관한 의사의 진단서를 첨부하여" -/
  f1 : w.illness = some .certified
  /-- [s11] 원문: "응소할 수 없다는 취지의 신고서를 제출한 사실이 있었음" -/
  f2 : w.illnessReported = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.postponeDenied = none
  /-- [s10] 원문: "1968.3.16 경 그해 5.19에 제33사단에서 실시하는 근무소집의 영장을 수령하였다는 사실" -/
  f4 : w.noticeOn = some 19680316

theorem holding (w : World) (hf : Findings w) : ¬ Evasion w := by
  exact not_evasion_of_cause w (Or.inl ⟨Or.inr ⟨hf.f1, 19680316, hf.f4, by decide⟩, hf.f2, hf.f3⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    illness := some .certified
    illnessReported := some true
    postponeDenied := none
    noticeOn := some 19680316 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C70Do128
