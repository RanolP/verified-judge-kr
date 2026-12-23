import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1997-09-26 선고 97누9154 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-09-26_97누9154.md` (sha256 `3c218c2a65840485…`).
문장 대장: `docs/lux13/ledger/97누9154.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C97Nu9154

namespace I1

/-!
## 쟁점 97누9154-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s18] 원문: "룸살롱 영업장소에 해당한다고 볼 수 없다고 할 것이니, 같은 취지의 원심판결은 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m3] 원문: "구 지방세법시행령(1995. 12. 30. 대통령령 제14878호로 개정되기 전의 것) 제84조의3 제1항 제1호의3" -/
  f1 : w.decreeBefore = some 14878
  /-- [m5] 원문: "구 지방세법시행규칙(1995. 12. 30. 내무부령 제668호로 개정되기 전의 것) 제46조의2 제1항 제5호 (2)목" -/
  f2 : w.ruleBefore = some 668
  /-- [s16] 원문: "달리 밴드나 유흥접객원을 고용하고 있지 않으며" -/
  f3 : w.hostesses = false
  /-- [s16] 원문: "객실은 모두 31개로서" -/
  f4 : w.roomCount = some 31
  /-- [s16] 원문: "그 전용면적이 847.34㎡인데" -/
  f5 : w.venueExclusiveArea = some (.m2 8473400)
  /-- [s16] 원문: "객실 462.01㎡" -/
  f6 : w.roomArea = some (.m2 4620100)

theorem holding (w : World) (hf : Findings w) : ¬ RoomVenue w := by
  intro h
  have h1 := hf.f1
  have h2 := hf.f2
  have h3 := hf.f3
  cases h <;> simp_all [OldRule, RuleV, DecreeV, inForce]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14878
    ruleBefore := some 668
    roomCount := some 31
    venueExclusiveArea := some (.m2 8473400)
    roomArea := some (.m2 4620100) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C97Nu9154
