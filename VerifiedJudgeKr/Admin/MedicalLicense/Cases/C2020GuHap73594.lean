import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울행정법원 2021-03-18 선고 2020구합73594 (면허취소처분취소청구의소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2021-03-18_2020구합73594.md` (sha256 `8c1ea1c5a86e278d…`).
문장 대장: `docs/med66/ledger/2020구합73594.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2020GuHap73594

namespace I1

/-!
## 쟁점 2020구합73594-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s45] 원문: "이 사건 처분은 구 의료법 제65조 제1항 단서 제1호에 따른 것으로 처분사유가 충분히 인정된다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "2020. 5. 18. 원고에게 의사면허취소처분" -/
  f1 : w.dispDate = some 20200518
  /-- [s11] 원문: "2016. 5. 12. 상고기각판결(2016도2139)을 선고하여, 같은 날 원고에 대한 위 항소심판결이 그대로 확정되었다" -/
  f2 : w.sentenceFinal = some 20160512
  /-- [s12] 원문: "유죄로 최종 확정된 의료법 위반 및 특정경제범죄 가중처벌 등에 관한 법률 위반(사기)의 범죄사실" -/
  f3 : w.medLawCrime = some true
  /-- [s11] 원문: "2016. 1. 21. 원고에게 징역 2년에 집행유예 3년을" -/
  f4 : w.sentence = some .suspended
  /-- [s44] 원문: "집행유예기간이 도과한 다음에, 피고가 원고의 의사면허를 취소하는 내용의 이 사건 처분을 하였음" -/
  f5 : w.disqEnded = some true

theorem holding (w : World) (hf : Findings w) : MustRevoke w := by
  have _ := hf.f5
  exact mustRevoke_of_crime w hf.f1 (by decide) hf.f2 (by decide) hf.f3 (Or.inl hf.f4)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20200518
    sentenceFinal := some 20160512
    medLawCrime := some true
    sentence := some .suspended
    disqEnded := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020구합73594-2 — 검증용(사후 검증)

법원의 결론: 재량권을 일탈·남용하지 않았다
[s50] 원문: "이 사건 처분은 행정청에 재량권이 부여되지 않은 기속행위에 해당할 뿐이어서, 법원이나 행정청이 임의로 처분의 양정을 감경할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "2020. 5. 18. 원고에게 의사면허취소처분" -/
  f1 : w.dispDate = some 20200518
  /-- [s11] 원문: "2016. 5. 12. 상고기각판결(2016도2139)을 선고하여, 같은 날 원고에 대한 위 항소심판결이 그대로 확정되었다" -/
  f2 : w.sentenceFinal = some 20160512
  /-- [s12] 원문: "유죄로 최종 확정된 의료법 위반 및 특정경제범죄 가중처벌 등에 관한 법률 위반(사기)의 범죄사실" -/
  f3 : w.medLawCrime = some true
  /-- [s11] 원문: "2016. 1. 21. 원고에게 징역 2년에 집행유예 3년을" -/
  f4 : w.sentence = some .suspended
  /-- [s44] 원문: "집행유예기간이 도과한 다음에, 피고가 원고의 의사면허를 취소하는 내용의 이 사건 처분을 하였음" -/
  f5 : w.disqEnded = some true

theorem holding (w : World) (hf : Findings w) : NoDiscretion w := by
  have _ := hf.f5
  exact Or.inl (mustRevoke_of_crime w hf.f1 (by decide) hf.f2 (by decide) hf.f3 (Or.inl hf.f4))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20200518
    sentenceFinal := some 20160512
    medLawCrime := some true
    sentence := some .suspended
    disqEnded := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C2020GuHap73594
