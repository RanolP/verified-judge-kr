import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2000-02-08 선고 98두1123 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-02-08_98두1123.md` (sha256 `835aa451ed521d85…`).
문장 대장: `docs/pit_onehouse/ledger/98두1123.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C98Du1123

namespace I1

/-!
## 쟁점 98두1123-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s12] 원문: "비과세 범위는 양 건물의 전체면적 중 주택의 면적과 주택 이외의 면적을 비교하여 결정하여야 하고, 주택겸용건물만을 떼어내 그 면적 중 주택의 면적과 주택 이외의 면적을 비교하여 결정할 수는 없다"

**미증명** (no_facts): MixedExcluded에 필요한 주택 면적과 주택 외 면적(dwellingArea, otherArea)을 말하는 구절이 없고, 두 건물 전체로 비교하면 주택 면적이 주택 외 면적보다 작거나 같다는 판단 구절도 없다. 법원은 비교의 범위(동일 부수토지 위 양 건물 전체)만 판단하고 '같은 결론에 이른 원심판결은 정당'하다고 했을 뿐이다. 쟁점 부분이 '다른 목적의 건물'이라는 구절도 따로 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제3항, 제4항" -/
  f2 : w.decreeBefore = some 14467
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C98Du1123
