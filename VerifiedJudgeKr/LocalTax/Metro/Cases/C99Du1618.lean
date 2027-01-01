import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2001-04-10 선고 99두1618 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-04-10_99두1618.md` (sha256 `34d033de21c8a09a…`).
문장 대장: `docs/metro13/ledger/99두1618.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C99Du1618

namespace I1

/-!
## 쟁점 99두1618-1 — 보정용

법원의 결론: 중과하지 않는다
[s8] 원문: "이 사건 토지 및 건물에 관한 위 각 등기는 법 제138조 제1항 제3호의 등록세 중과대상인 지점 설치에 따른 부동산등기에 해당하지 않는다고 판단하였는바, 살펴보니 원심의 위와 같은 인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: other_purpose_acquisition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1998. 12. 31. 법률 제5615호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 5615
  /-- [m1] 원문: "구 지방세법시행령(1998. 7. 16. 대통령령 제15835호로 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 15835
  /-- [s8] 원문: "법 제138조 제1항 제3호의 등록세 중과대상인 지점 설치에 따른 부동산등기" -/
  f3 : w.basis = .metroCorp
  /-- [s8] 원문: "법 제138조 제1항 제3호의 등록세 중과대상인 지점 설치에 따른 부동산등기" -/
  f4 : w.tax = .registration
  /-- [s8] 원문: "법 제138조 제1항 제3호의 등록세 중과대상인 지점 설치에 따른 부동산등기" -/
  f5 : w.eventKind = .branch
  /-- [s8] 원문: "이 사건 건물에 관하여는 각 점포별로 구분하여 1995. 11. 24. 그 전부에 관한 소유권보존등기를 경료하고" -/
  f6 : w.regDate = some 19951124
  /-- [s8] 원문: "1996. 1. 16. 이 사건 건물에 지점설치등기를 하고" -/
  f7 : w.eventDate = some 19960116
  /-- [s8] 원문: "1996. 1. 24. 관할세무서에 사업자등록을 하여" -/
  f8 : w.branchRegistered = some true
  /-- [s8] 원문: "원고는 이 사건 토지 및 건물을 분양 목적으로 취득하였으나 그 중 이 사건 목욕장을 소외 1에게 분양할 수 없게 되자 그 목욕장시설을 유지하기 위하여 다른 사람에게 분양할 때까지 한시적으로 이 사건 목욕장에서 목욕장업을 운영하고자 지점을 설치한 것" -/
  f9 : w.acqLink = some .otherPurpose

theorem holding (w : World) (hf : Findings w) : ¬ Heavy w := by
  apply not_heavy_of_not_scope w hf.f3
  intro hs
  rcases hs with (⟨⟨_, ht⟩, _⟩ | ⟨_, _, _, hr⟩ | ⟨_, hoff, _⟩ | ⟨_, hoff, _⟩) | ⟨_, hb⟩
  · rw [hf.f4] at ht
    cases ht
  · simp [hf.f9] at hr
  · rcases hoff with hl | ⟨t, ht, hlt⟩
    · simp [decreeLacks, hf.f2] at hl
    · simp [taxDate, hf.f4, hf.f6] at ht
      subst ht
      exact absurd hlt (by decide)
  · rcases hoff with hl | ⟨t, ht, hlt⟩
    · simp [decreeLacks, hf.f2] at hl
    · simp [taxDate, hf.f4, hf.f6] at ht
      subst ht
      exact absurd hlt (by decide)
  · rcases hb with ⟨⟨_, ht⟩, _⟩ | ⟨_, hon, _⟩ | ⟨_, _, _, hr⟩ | ⟨_, hoff, _⟩
    · rw [hf.f4] at ht
      cases ht
    · rcases hon with ⟨hh, _⟩ | ⟨hh, _⟩ <;> simp [decreeHas, hf.f2] at hh
    · simp [hf.f9] at hr
    · rcases hoff with hl | ⟨_, e, he, hlt⟩
      · simp [decreeLacks, hf.f2] at hl
      · rw [hf.f7] at he
        cases he
        exact absurd hlt (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5615
    decreeBefore := some 15835
    eventKind := .branch
    regDate := some 19951124
    eventDate := some 19960116
    branchRegistered := some true
    acqLink := some .otherPurpose }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C99Du1618
