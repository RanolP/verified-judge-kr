import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울고등법원 1997-02-12 선고 96구25427 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/서울고등법원_1997-02-12_96구25427.md` (sha256 `42d2f6dfe6307c79…`).
문장 대장: `docs/pit_onehouse/ledger/96구25427.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C96Gu25427

namespace I1

/-!
## 쟁점 96구25427-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s20] 원문: "이 사건 건물 전체를 주택으로 보아 1세대 1주택의 비과세 대상이 된다고 하여야 할 것이니"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제15조 제3항" -/
  f1 : w.decreeBefore = some 14083
  /-- [s9] 원문: "1989. 6. 2.에 이르러 위 토지 및 건물을 소외 1, 소외 2에게 양도하여" -/
  f2 : w.transfer = some 19890602
  /-- [s20] 원문: "이 사건 건물 중 주택으로 사용된 면적은 1층의 일부 29.88㎡와 2층 전부 133.42㎡ 및 3층의 일부 49.33㎡ 도합 212.63㎡" -/
  f3 : w.dwellingArea = some 21263
  /-- [s9] 원문: "지상 1층 건물 133.55㎡를 매입하여 같은 날 위 토지에 관하여 원고 명의의 소유권이전등기를 경료하였고, 같은 해 8.경 위 건물에 2층 133.42㎡를 증축하여 같은 해 8. 24. 원고 명의의 소유권보존등기를 경료하였으며, 그 후 1988년에 이르러 위 건물에 3층 96.19㎡를 증축" -/
  f4 : w.otherArea = some 15053
  /-- [s9] 원문: "원고가 1977. 5. 2. 성남시 (주소 생략) 대 170.2㎡와 그 지상 1층 건물 133.55㎡를 매입하여 같은 날 위 토지에 관하여 원고 명의의 소유권이전등기를 경료하였고" -/
  f5 : w.acquired = some 19770502
  /-- [s9] 원문: "위 토지 및 건물을 소외 1, 소외 2에게 양도하여" -/
  f6 : w.subject = .house

theorem holding (w : World) (hf : Findings w) : Alone w → OneHouse w ∧ WholeHouse w := by
  intro h1
  refine ⟨⟨by simp [SubjectOk, hf.f6], single_of_alone w h1, 19890602, Or.inl ⟨hf.f2, Or.inl (by simp [hf.f6])⟩, ?_⟩, 21263, 15053, hf.f3, hf.f4, by decide⟩
  exact Or.inr (Or.inr (Or.inl ⟨by simp [On, hf.f1, hf.f2], by simp [Off, hf.f1, hf.f2], Or.inr (Or.inl ⟨19770502, Or.inl hf.f5, by decide⟩)⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14083
    transfer := some 19890602
    dwellingArea := some 21263
    otherArea := some 15053
    acquired := some 19770502 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C96Gu25427
