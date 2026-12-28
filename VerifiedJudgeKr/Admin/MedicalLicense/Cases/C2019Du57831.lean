import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2021-03-11 선고 2019두57831 (의료기관개설허가취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2021-03-11_2019두57831.md` (sha256 `30be69eb57099b95…`).
문장 대장: `docs/med66/ledger/2019두57831.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2019Du57831

namespace I1

/-!
## 쟁점 2019두57831-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s54] 원문: "의료기관 개설 허가 취소처분의 처분사유에 해당된다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: corp_rep
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "‘원고의 대표자로서 이 사건 병원을 운영하면서 피해자 국민건강보험공단을 기망하여 2013. 10. 1.경부터 2015. 3. 23.경까지 요양급여비용으로 총 63,842,330원을 편취하였다.’는 범죄사실로 사기죄가 인정되어" -/
  f1 : w.convicted = some .corpRep ∧ w.billedHere = some true
  /-- [s11] 원문: "소외인은 두 죄에 대하여 징역 1년 6개월, 집행유예 2년 등을 선고받았고" -/
  f2 : w.sentence = some .suspended
  /-- [s11] 원문: "이 항소심 판결은 상고가 기각되어 그대로 확정되었다(대법원 2017. 6. 23.자 2017도6887 결정)" -/
  f3 : w.sentenceFinal = some 20170623
  /-- [s12] 원문: "피고는 2018. 8. 9. 원고에 대하여" -/
  f4 : w.dispDate = some 20180809
  /-- [s11] 원문: "2013. 10. 1.경부터 2015. 3. 23.경까지 요양급여비용으로 총 63,842,330원을 편취하였다.’는 범죄사실로" -/
  f5 : w.actDate = some 20131001

theorem holding (w : World) (hf : Findings w) : MustClose w := by
  exact ⟨⟨_, hf.f1.1⟩, hf.f1.2, ⟨_, hf.f5, by decide⟩, Or.inl hf.f2, _, hf.f4, _, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    convicted := some .corpRep
    billedHere := some true
    actDate := some 20131001
    sentence := some .suspended
    sentenceFinal := some 20170623
    dispDate := some 20180809 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019두57831-2 — 보정용

법원의 결론: 재량권을 일탈·남용하지 않았다
[s22] 원문: "개설 허가 취소처분(또는 폐쇄명령)을 하여야 할 뿐 선택재량을 가지지 못한다"

이 판결이 스스로 세운 법리로 증명함: corp_rep, must_close
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "‘원고의 대표자로서 이 사건 병원을 운영하면서 피해자 국민건강보험공단을 기망하여 2013. 10. 1.경부터 2015. 3. 23.경까지 요양급여비용으로 총 63,842,330원을 편취하였다.’는 범죄사실로 사기죄가 인정되어" -/
  f1 : w.convicted = some .corpRep ∧ w.billedHere = some true
  /-- [s11] 원문: "소외인은 두 죄에 대하여 징역 1년 6개월, 집행유예 2년 등을 선고받았고" -/
  f2 : w.sentence = some .suspended
  /-- [s11] 원문: "이 항소심 판결은 상고가 기각되어 그대로 확정되었다(대법원 2017. 6. 23.자 2017도6887 결정)" -/
  f3 : w.sentenceFinal = some 20170623
  /-- [s12] 원문: "피고는 2018. 8. 9. 원고에 대하여" -/
  f4 : w.dispDate = some 20180809
  /-- [s11] 원문: "2013. 10. 1.경부터 2015. 3. 23.경까지 요양급여비용으로 총 63,842,330원을 편취하였다.’는 범죄사실로" -/
  f5 : w.actDate = some 20131001

theorem holding (w : World) (hf : Findings w) : NoDiscretion w := by
  exact Or.inr (⟨⟨_, hf.f1.1⟩, hf.f1.2, ⟨_, hf.f5, by decide⟩, Or.inl hf.f2, _, hf.f4, _, hf.f3, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    convicted := some .corpRep
    billedHere := some true
    actDate := some 20131001
    sentence := some .suspended
    sentenceFinal := some 20170623
    dispDate := some 20180809 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C2019Du57831
