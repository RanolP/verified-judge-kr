import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1997-12-12 선고 97누7851 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-12-12_97누7851.md` (sha256 `9ab4fde6b52a9d66…`).
문장 대장: `docs/lux13/ledger/97누7851.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C97Nu7851

namespace I1

/-!
## 쟁점 97누7851-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s10] 원문: "이 사건 룸가요반주 영업장을 룸살롱 영업장소에 해당한다고 본 것은 정당하고"

**미증명** (no_facts): 룸살롱 호(RoomVenue.roomOld)는 식품위생법의 유흥음식점 영업장(venue = .bar 또는 .danceBar)일 것을 요구하는데, 판결문은 '이 사건 룸가요반주 영업장'이라고만 하고 그 영업장의 허가 업종이나 유흥음식점인지를 말하는 구절이 없다. 적용 문언(개정 전 시행령·시행규칙)과 객실 수 요건만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m4] 원문: "구 지방세법시행령(1993. 12. 31. 대통령령 제14041호로 개정되기 전의 것) 제84조의3 제1항 제1호의3" -/
  f1 : w.decreeBefore = some 14041
  /-- [m6] 원문: "구 지방세법시행규칙(1993. 9. 10. 내무부령 제592호로 개정되기 전의 것) 제46조의2 제1항 제5호" -/
  f2 : w.ruleBefore = some 592
  /-- [s10] 원문: "밀폐된 객실 9개가 설치되어 있는" -/
  f3 : w.roomCount = some 9

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldRule w 436 592 19850902 19930910 ∧ ∃ n, w.roomCount = some n ∧ 1 ≤ n := by
  refine ⟨?_, 9, hf.f3, by decide⟩
  simp [OldRule, DecreeV, RuleV, inForce, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14041
    ruleBefore := some 592
    roomCount := some 9 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C97Nu7851
