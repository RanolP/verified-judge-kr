import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1997-12-26 선고 97누2191 (토지수용이의재결처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_1997-12-26_97누2191.md` (sha256 `aec4c7e0d84bc484…`).
문장 대장: `docs/plan48/ledger/97누2191.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C97Nu2191

namespace I1

/-!
## 쟁점 97누2191-1 — 검증용(사후 검증)

법원의 결론: 수용할 수 있다(다툰 요건을 갖췄다)
[s10] 원문: "28.1㎡를 수용하지 않았더라도 위법하지 않다고 한 결론은 옳으므로"

이 판결이 스스로 세운 법리로 증명함: part_taking
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "도시계획법 제25조" -/
  f1 : w.law = some .old
  /-- [s10] 원문: "이 사건 토지라 한다)만을 수용하고" -/
  f2 : w.target = some .land
  /-- [s10] 원문: "당초 실시계획인가·고시에 포함된" -/
  f3 : w.planApproved = some true
  /-- [s10] 원문: "당초 실시계획인가·고시에 포함된" -/
  f4 : w.planNoticed = some true
  /-- [s10] 원문: "대 269.8㎡ 중 241.7㎡" -/
  f5 : w.parcelDm2 = some 2698
  /-- [s10] 원문: "241.7㎡(이하 이 사건 토지라 한다)만을 수용하고" -/
  f6 : w.takenDm2 = some 2417

theorem holding (w : World) (hf : Findings w) : PartTakingAllowed w := by
  exact ⟨hf.f1, ⟨Or.inl hf.f3, hf.f4⟩, 2698, 2417, hf.f5, hf.f6, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    target := some .land
    planApproved := some true
    planNoticed := some true
    parcelDm2 := some 2698
    takenDm2 := some 2417 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C97Nu2191
