import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울행정법원 2019-07-11 선고 2019구합54382 (의사면허취소처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2019-07-11_2019구합54382.md` (sha256 `85957c53c1d0853b…`).
문장 대장: `docs/med66/ledger/2019구합54382.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2019GuHap54382

namespace I1

/-!
## 쟁점 2019구합54382-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s33] 원문: "이 사건 처분사유는 인정된다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고는 2018. 11. 2. 아래와 같은 처분사유로 원고에 대하여 의사면허 취소처분을 하였다" -/
  f1 : w.dispDate = some 20181102
  /-- [s11] 원문: "위 판결은 2018. 9. 14. 확정되었다" -/
  f2 : w.sentenceFinal = some 20180914
  /-- [s10] 원문: "배임수재죄 및 의료법위반죄의 범죄사실로" -/
  f3 : w.medLawCrime = some true
  /-- [s10] 원문: "징역 1년에 집행유예 2년의 유죄판결을 선고받았다" -/
  f4 : w.sentence = some .suspended

theorem holding (w : World) (hf : Findings w) : MustRevoke w := by
  exact mustRevoke_of_crime w hf.f1 (by decide) hf.f2 (by decide) hf.f3 (Or.inl hf.f4)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20181102
    sentenceFinal := some 20180914
    medLawCrime := some true
    sentence := some .suspended }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019구합54382-2 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용하지 않았다
[s43] 원문: "원고의 재량권 일탈·남용 주장은 이유 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고는 2018. 11. 2. 아래와 같은 처분사유로 원고에 대하여 의사면허 취소처분을 하였다" -/
  f1 : w.dispDate = some 20181102
  /-- [s11] 원문: "위 판결은 2018. 9. 14. 확정되었다" -/
  f2 : w.sentenceFinal = some 20180914
  /-- [s10] 원문: "배임수재죄 및 의료법위반죄의 범죄사실로" -/
  f3 : w.medLawCrime = some true
  /-- [s10] 원문: "징역 1년에 집행유예 2년의 유죄판결을 선고받았다" -/
  f4 : w.sentence = some .suspended

theorem holding (w : World) (hf : Findings w) : NoDiscretion w := by
  exact Or.inl (mustRevoke_of_crime w hf.f1 (by decide) hf.f2 (by decide) hf.f3 (Or.inl hf.f4))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20181102
    sentenceFinal := some 20180914
    medLawCrime := some true
    sentence := some .suspended }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C2019GuHap54382
