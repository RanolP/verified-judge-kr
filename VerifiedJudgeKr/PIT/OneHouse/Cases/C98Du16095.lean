import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2000-07-07 선고 98두16095 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-07-07_98두16095.md` (sha256 `3ae0b3d72f1e1bde…`).
문장 대장: `docs/pit_onehouse/ledger/98두16095.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C98Du16095

namespace I1

/-!
## 쟁점 98두16095-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s11] 원문: "위 1층 및 2층을 시행령 제15조 제3항의 '다른 목적의 건물'로 보고 양도소득세를 산정한 이 사건 부과처분이 적법하다고 할 것이어서"

**미증명** (no_facts): MixedExcluded w에는 주택 면적이 주택 외 면적보다 작거나 같다는 사실(dwellingArea, otherArea)이 필요한데, 판결문에 각 층·부분의 면적 수치나 면적 대소를 말하는 구절이 없다. 1층 및 2층이 '다른 목적의 건물'이라는 판단(otherPurpose)만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제3항" -/
  f2 : w.decreeBefore = some 14467
  /-- [s11] 원문: "이 사건 주택의 양도시까지" -/
  f3 : w.subject = .house

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이 사건 주택의 1층 및 2층 부분은 주택이 아닌 '다른 목적의 건물'이라고 봄이 상당하므로" -/
  a1 : w.otherPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    otherPurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C98Du16095
