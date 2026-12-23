import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 2006-03-10 선고 2005두197 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-03-10_2005두197.md` (sha256 `7a6144f8519926f4…`).
문장 대장: `docs/lux13/ledger/2005두197.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C2005Du197

namespace I1

/-!
## 쟁점 2005두197-1 — 보정용

법원의 결론: 중과하지 않는다
[s10] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: dance_main
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법 시행령(2002. 12. 30. 대통령령 제17849호로 개정되기 전의 것) 제84조의3 제3항 제5호 (가)목" -/
  f1 : w.decreeBefore = some 17849
  /-- [m1] 원문: "구 지방세법(2002. 12. 30. 법률 제6838호로 개정되기 전의 것) 제112조 제2항 제4호" -/
  f2 : w.lawBefore = some 6838
  /-- [s9] 원문: "이 사건 주점은 재산세 중과세율이 적용되는 ‘무도유흥주점 영업장소’에 해당한다고 보기는 어렵다" -/
  f3 : w.tax = .property
  /-- [s9] 원문: "이 사건 유흥주점(스탠드바)" -/
  f4 : w.venue = .bar
  /-- [s9] 원문: "손님들이 노래를 부르거나 춤을 출 수 있도록 소규모의 공간이 마련되어 있기는 하나" -/
  f5 : w.danceSpace = true
  /-- [s9] 원문: "영업장의 전체 면적 511.92㎡" -/
  f6 : w.venueArea = some (.m2 5119200)

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "손님들이 춤을 추는 것은 부수적인 것에 불과한 점" -/
  a1 : ¬ w.danceMain

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DanceVenue w := by
  intro h
  have h1 := hf.f1
  have h2 := ha.a1
  cases h <;> simp_all [OldRule, DecreeV, inForce]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 17849
    lawBefore := some 6838
    tax := .property
    venue := .bar
    danceSpace := true
    venueArea := some (.m2 5119200) }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C2005Du197
