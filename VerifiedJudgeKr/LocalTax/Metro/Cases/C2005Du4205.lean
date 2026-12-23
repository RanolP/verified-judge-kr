import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2006-09-08 선고 2005두4205 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-08_2005두4205.md` (sha256 `22f460c41c41aef8…`).
문장 대장: `docs/metro13/ledger/2005두4205.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2005Du4205

namespace I1

/-!
## 쟁점 2005두4205-1 — 보정용

법원의 결론: 중과하지 않는다
[s15] 원문: "법 제138조 제1항 제3호 소정의 등록세 중과세 대상인 본점 전입에 따른 부동산등기에 해당하지 않는다고 판단한 것은 정당하고"

**미증명** (no_facts): 판결문에 등기일·취득일·전입일의 날짜가 하나도 없고 시행령에 '개정되기 전의 것' 표기도 없어, 적용되는 구 시행령 제102조 제2항의 버전을 규칙으로 정할 수 없다(선고일은 쓰지 않는다). 그래서 관련성 요건(`related`)이 아니라 용도 요건(`officeUse` 2009. 5. 21.~, `ownUse` ~1984. 4. 5.)을 묻는 버전의 가지를 배제하지 못해 `¬ Heavy w`가 닫히지 않는다. 전입 전의 본점 소재지도 없다. 관련성 요건을 묻는 버전(1984. 4. 6.~2009. 5. 20.)이 적용된다는 조건 아래의 `¬ Heavy w`만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2002. 12. 30. 법률 제6852호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 6852
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s15] 원문: "법 제138조 제1항 제3호 소정의 등록세 중과세 대상인 본점 전입에 따른 부동산등기" -/
  f4 : w.basis = .metroCorp
  /-- [s15] 원문: "법 제138조 제1항 제3호 소정의 등록세 중과세 대상인 본점 전입에 따른 부동산등기" -/
  f5 : w.tax = .registration
  /-- [s13] 원문: "원고의 본점 또한 이 사건 부동산이 아닌 서울 마포구 아현동 686 소재 건물로 전입한 사실" -/
  f6 : w.eventKind = .relocation
  /-- [s13] 원문: "원고의 본점 또한 이 사건 부동산이 아닌 서울 마포구 아현동 686 소재 건물로 전입한 사실" -/
  f7 : w.eventPlace = some .seoul
  /-- [s13] 원문: "원고의 본점 또한 이 사건 부동산이 아닌 서울 마포구 아현동 686 소재 건물로 전입한 사실" -/
  f8 : w.moved = some true
  /-- [s13] 원문: "서울 영등포구 양평동 5가 18, 19, 39 소재 이 사건 부동산" -/
  f9 : w.propPlace = some .seoul

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 부동산 등기와 원고의 본점 전입 사이에 관련성이 있다고 보기는 어렵다" -/
  a1 : ¬ w.related
  /-- [s13] 원문: "이 사건 부동산을 취득하여 소유권이전등기를 경료한 다음, 전 소유자인 주식회사 하이마트에게 임대함으로써 위 하이마트가 이 사건 부동산을 계속 사용하고 있을뿐더러, 그 이후 원고의 본점 또한 이 사건 부동산이 아닌 서울 마포구 아현동 686 소재 건물로 전입한 사실" -/
  a2 : BeforeEvent w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : OffB w 21498 20090521 → OnB w 11399 19840406 → ¬ Heavy w := by
  intro h1 h2
  apply not_heavy_of_not_scope w hf.f4
  have hlack : ∀ n, ¬ decreeLacks w n := by
    intro n
    simp [decreeLacks, hf.f2]
  have htd : taxDate w = w.regDate := by simp [taxDate, hf.f5]
  have hon : ∀ t e : Date, taxDate w = some t → w.eventDate = some e → ∀ n d, t < d → e < d → ¬ OnB w n d := by
    intro t e ht he n d htl hel hb
    rcases hb with ⟨_, (⟨t', ht', hle⟩ | ⟨a', ha', _⟩)⟩ | ⟨_, e', he', hle⟩
    · have := ht.symm.trans ht'
      cases this
      exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le htl hle)
    · rw [hf.f3] at ha'
      cases ha'
    · have := he.symm.trans he'
      cases this
      exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hel hle)
  obtain ⟨e, a, he, hac, hlt⟩ := ha.a2
  intro hs
  rcases hs with (⟨⟨_, ht'⟩, _⟩ | ⟨_, _, _, hr⟩ | ⟨_, _, _, ⟨e2, a2, he2, ha2, hle, _⟩, _⟩ | ⟨_, hoff, ⟨e3, r3, he3, hr3, hle3⟩, _⟩) | ⟨_, hb⟩
  · rw [hf.f5] at ht'
    cases ht'
  · exact ha.a1 hr
  · have := he.symm.trans he2
    cases this
    have := hac.symm.trans ha2
    cases this
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt hle)
  · rcases hoff with hl | ⟨t4, ht4, hlt4⟩
    · exact hlack _ hl
    · have hr4 : w.regDate = some t4 := htd ▸ ht4
      have := hr3.symm.trans hr4
      cases this
      exact hon r3 e3 ht4 he3 11399 19840406 (Nat.lt_trans hlt4 (by decide)) (Nat.lt_of_le_of_lt hle3 (Nat.lt_trans hlt4 (by decide))) h2
  · rcases hb with ⟨⟨_, ht'⟩, _⟩ | ⟨_, hb1, _⟩ | ⟨_, _, _, hr⟩ | ⟨_, hoffb, _⟩
    · rw [hf.f5] at ht'
      cases ht'
    · rcases h1 with hl | ⟨⟨t, ht, htl⟩, ⟨e1, he1, hel⟩⟩
      · exact hlack _ hl
      · exact hon t e1 ht he1 _ _ htl hel hb1
    · exact ha.a1 hr
    · rcases hoffb with hl | ⟨⟨t, ht, htl⟩, ⟨e1, he1, hel⟩⟩
      · exact hlack _ hl
      · exact hon t e1 ht he1 _ _ htl hel h2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6852
    eventKind := .relocation
    eventPlace := some .seoul
    moved := some true
    propPlace := some .seoul
    eventDate := some 20030101
    acqDate := some 20020101 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨by simp [model, World.base], ⟨20030101, 20020101, rfl, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2005Du4205
