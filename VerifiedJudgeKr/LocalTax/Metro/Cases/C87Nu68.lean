import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1987-10-13 선고 87누68 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-10-13_87누68.md` (sha256 `722d2cb917d91c2c…`).
문장 대장: `docs/metro13/ledger/87누68.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C87Nu68

namespace I1

/-!
## 쟁점 87누68-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s16] 원문: "이와 같은 원판결 판단은 위에서 본 이치에 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "지방세법시행령(1985.8.26 대통령령 제11751호로 개정되기전의 것) 제102조 제2항" -/
  f1 : w.decreeBefore = some 11751
  /-- [s14] 원문: "지방세법시행령 제102조제2항 소정의 지점의 설치에 따른 부동산취득등기" -/
  f2 : w.basis = .metroCorp
  /-- [s15] 원문: "피고의 이 사건 등록세와 방위세의 과세처분" -/
  f3 : w.tax = .registration
  /-- [s14] 원문: "지방세법시행령 제102조제2항 소정의 지점의 설치에 따른 부동산취득등기" -/
  f4 : w.eventKind = .branch
  /-- [s12] 원문: "1985.6.24 소외 금고의 본점사무실이 있는 부동산을 양수하게 되어 같은 해 7.2 원고의 본점사무실을 그곳에 이전하고 당초 본점으로 사용하던 이 사건 부동산에 원고의 남문지점을 설치하는 내용의 변경등기를 하였다" -/
  f5 : w.eventDate = some 19850702
  /-- [s12] 원문: "1981.4.17 이 사건에서 문제가 된 부동산(이하 이 사건 부동산이라고 한다)을 원고가 매수취득하여" -/
  f6 : w.acqDate = some 19810417
  /-- [s12] 원문: "1981.10.6부터 원고의 본점사무실로 사용하던 중에 1985.5.11 재무부장관으로부터 소외 주식회사 국민상호신용금고(이하 소외 금고라고 한다)의 자산과 부채를 원고가 양수하라는 계약이전명령을 받고 그에 따라 1985.6.24 소외 금고의 본점사무실이 있는 부동산을 양수하게 되어 같은 해 7.2 원고의 본점사무실을 그곳에 이전하고 당초 본점으로 사용하던 이 사건 부동산에 원고의 남문지점을 설치하는" -/
  f7 : w.acqLink = some .otherPurpose

theorem holding (w : World) (hf : Findings w) : ¬ Heavy w := by
  apply not_heavy_of_not_scope w hf.f2
  have hw : ¬ Within5y w := by
    intro ⟨e, a, he, ha', h1, _⟩
    rw [hf.f5] at he
    rw [hf.f6] at ha'
    cases he
    cases ha'
    exact absurd h1 (by decide)
  intro hs
  rcases hs with (⟨⟨_, ht⟩, _⟩ | ⟨_, _, h1, _⟩ | ⟨_, _, _, h1, _⟩ | ⟨_, hoff, ⟨e, r, he, hr, h1⟩, _⟩) | ⟨_, hb⟩
  · simp [hf.f3] at ht
  · exact hw h1
  · exact hw h1
  · rcases hoff with hl | ⟨t, ht, hlt⟩
    · simp [decreeLacks, hf.f1] at hl
    · simp [taxDate, hf.f3] at ht
      rw [hr] at ht
      cases ht
      rw [hf.f5] at he
      cases he
      exact absurd (Nat.lt_of_le_of_lt h1 hlt) (by decide)
  · rcases hb with ⟨⟨_, ht⟩, _⟩ | ⟨_, hon, _⟩ | ⟨_, _, _, hr⟩ | ⟨_, hoff, _⟩
    · simp [hf.f3] at ht
    · rcases hon with ⟨hh, _⟩ | ⟨hh, _⟩ <;> simp [decreeHas, hf.f1] at hh
    · simp [hf.f7] at hr
    · rcases hoff with hl | ⟨_, e, he, hlt⟩
      · simp [decreeLacks, hf.f1] at hl
      · rw [hf.f5] at he
        cases he
        exact absurd hlt (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 11751
    eventKind := .branch
    eventDate := some 19850702
    acqDate := some 19810417
    acqLink := some .otherPurpose }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C87Nu68
