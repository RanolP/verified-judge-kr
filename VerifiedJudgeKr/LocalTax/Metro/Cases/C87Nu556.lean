import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1989-01-31 선고 87누556 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-01-31_87누556.md` (sha256 `e56ad2ad898d93fd…`).
문장 대장: `docs/metro13/ledger/87누556.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C87Nu556

namespace I1

/-!
## 쟁점 87누556-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s16] 원문: "같은법시행령 제102조 제2항 소정의 등록세 중과대상이라고 볼 수는 없다고 할 것이다."

이 판결이 스스로 세운 법리로 증명함: other_purpose_acquisition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "지방세법 제138조 제1항 제3호의 대도시내에서의 법인의 지점설치에 따른 부동산등기로 보고 등록세를 중과하여 이 사건 부과처분을 한 사실" -/
  f1 : w.basis = .metroCorp
  /-- [s9] 원문: "지방세법 제138조 제1항 제3호의 대도시내에서의 법인의 지점설치에 따른 부동산등기로 보고 등록세를 중과하여 이 사건 부과처분을 한 사실" -/
  f2 : w.tax = .registration
  /-- [s9] 원문: "지방세법 제138조 제1항 제3호의 대도시내에서의 법인의 지점설치에 따른 부동산등기로 보고 등록세를 중과하여 이 사건 부과처분을 한 사실" -/
  f3 : w.eventKind = .branch
  /-- [s13] 원문: "원고기금 부산신용조사센타는 1984.1.19.경 운영계획안이 작성되어 1985.8.20.에 설치된 사실이 인정되는 바" -/
  f4 : w.eventDate = some 19850820
  /-- [s8] 원문: "부산 부산진구 범천동 848의 8 지상에 이 사건 건물을 신축한 후 그해 12.20. 소유권보존등기를 한 사실과 그후 1985.8.20. 원고기금의 부산신용조사센타를 설치하고 위 건물 중 2층을 위 신용조사센타의 사무실로 사용하게 되자" -/
  f5 : w.eventPlace = some .busan
  /-- [s8] 원문: "부산 부산진구 범천동 848의 8 지상에 이 사건 건물을 신축한 후" -/
  f6 : w.propPlace = some .busan
  /-- [s13] 원문: "이 사건 건물은 원고기금이 부산지점의 사옥으로 사용하기 위하여 1982.9.11. 신축하여 그 해 12.20. 소유권보존등기를 마쳤던 것임은 원심확정 사실과 같으므로" -/
  f7 : w.acqDate = some 19820911
  /-- [s13] 원문: "이 사건 건물은 원고기금이 부산지점의 사옥으로 사용하기 위하여 1982.9.11. 신축하여 그 해 12.20. 소유권보존등기를 마쳤던 것임은 원심확정 사실과 같으므로" -/
  f8 : w.regDate = some 19821220
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.decreeAsOf = none
  /-- [s13] 원문: "원고기금 부산신용조사센타는 1984.1.19.경 운영계획안이 작성되어 1985.8.20.에 설치된 사실이 인정되는 바, 이 사건 건물은 원고기금이 부산지점의 사옥으로 사용하기 위하여 1982.9.11. 신축하여 그 해 12.20. 소유권보존등기를 마쳤던 것임은 원심확정 사실과 같으므로" -/
  f11 : w.acqLink = some .otherPurpose

theorem holding (w : World) (hf : Findings w) : ¬ Heavy w := by
  apply not_heavy_of_not_scope w hf.f1
  have hw : ¬ Within5y w := by
    intro ⟨e, a, he, ha', h1, _⟩
    rw [hf.f4] at he
    rw [hf.f7] at ha'
    cases he
    cases ha'
    exact absurd h1 (by decide)
  intro hs
  rcases hs with (⟨⟨_, ht⟩, _⟩ | ⟨_, _, h1, _⟩ | ⟨_, _, _, h1, _⟩ | ⟨_, _, ⟨e, r, he, hr, h1⟩, _⟩) | ⟨_, hb⟩
  · simp [hf.f2] at ht
  · exact hw h1
  · exact hw h1
  · rw [hf.f4] at he
    rw [hf.f8] at hr
    cases he
    cases hr
    exact absurd h1 (by decide)
  · rcases hb with ⟨⟨_, ht⟩, _⟩ | ⟨_, hon, _⟩ | ⟨_, _, _, hr⟩ | ⟨_, hoff, _⟩
    · simp [hf.f2] at ht
    · rcases hon with ⟨_, ⟨t, ht, hle⟩ | ⟨a, ha', _⟩⟩ | ⟨_, e, he, hle⟩
      · simp [taxDate, hf.f2, hf.f8] at ht
        subst ht
        exact absurd hle (by decide)
      · simp [hf.f10] at ha'
      · rw [hf.f4] at he
        cases he
        exact absurd hle (by decide)
    · simp [hf.f11] at hr
    · rcases hoff with hl | ⟨_, e, he, hlt⟩
      · simp [decreeLacks, hf.f9] at hl
      · rw [hf.f4] at he
        cases he
        exact absurd hlt (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    eventDate := some 19850820
    eventPlace := some .busan
    propPlace := some .busan
    acqDate := some 19820911
    regDate := some 19821220
    acqLink := some .otherPurpose }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C87Nu556
