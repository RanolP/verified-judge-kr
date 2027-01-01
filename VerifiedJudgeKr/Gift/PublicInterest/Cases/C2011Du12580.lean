import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 2013-06-27 선고 2011두12580 (증여세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-06-27_2011두12580.md` (sha256 `d77152b753ceda87…`).
문장 대장: `docs/gift48/ledger/2011두12580.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C2011Du12580

namespace I1

/-!
## 쟁점 2011두12580-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s17] 원문: "이 사건 각 토지는 상증세법 제48조 제2항 제1호가 규정한 증여세 과세대상이 된다고 봄이 타당하다"

이 판결이 스스로 세운 법리로 증명함: revoked_confirms
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "2004. 5. 29.까지 건축공사에 착공하지 못하였다" -/
  f1 : w.used = some false
  /-- [s16] 원문: "2004. 5. 31. 원고에 대한 의료법인 설립허가를 취소" -/
  f2 : w.licenseRevoked = true
  /-- [s13] 원문: "사용기한 연장’을 인정받았으나" -/
  f3 : w.ministerRecognized = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "원고에게 책임을 돌릴 수 없는 특별한 사정이 있었다고 보기도" -/
  a1 : ¬ w.specialCircumstance

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RevokedBreach w := by
  exact ⟨hf.f1, hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    used := some false
    licenseRevoked := true
    ministerRecognized := some true
    specialCircumstance := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C2011Du12580
