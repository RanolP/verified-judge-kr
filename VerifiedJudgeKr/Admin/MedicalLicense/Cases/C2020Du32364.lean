import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2022-02-10 선고 2020두32364 (의사면허취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2022-02-10_2020두32364.md` (sha256 `5371644f496ab69f…`).
문장 대장: `docs/med66/ledger/2020두32364.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2020Du32364

namespace I1

/-!
## 쟁점 2020두32364-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s18] 원문: "의료법 제65조 제1항 제1호, 제8조 제4호에 정한 의료인 면허취소사유에 해당한다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: ideal_concurrence
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2018. 11. 2. 원고에 대하여 의료법 제65조 제1항 제1호에 따라 의사면허 취소처분을 하였다" -/
  f1 : w.dispDate = some 20181102
  /-- [s12] 원문: "원고의 항소와 상고가 모두 기각되어 그대로 확정되었다(부산고등법원 2018. 5. 31. 선고 2018노27 판결, 대법원 2018. 9. 14. 자 2018도9931 결정" -/
  f2 : w.sentenceFinal = some 20180914
  /-- [s12] 원문: "각 의료법 위반죄와 형법 제357조 제1항에 정한 각 배임수재죄를 인정하여" -/
  f3 : w.medLawCrime = some true
  /-- [s12] 원문: "징역 1년에 집행유예 2년을 선고하였다" -/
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

end VJK.Admin.MedicalLicense.Cases.C2020Du32364
