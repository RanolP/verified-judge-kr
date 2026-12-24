import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2008-06-26 선고 2006두2626 (종합토지세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-06-26_2006두2626.md` (sha256 `a16da099abf132c2…`).
문장 대장: `docs/ltx106/ledger/2006두2626.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2006Du2626

namespace I2

/-!
## 쟁점 2006두2626-2 — 보정용

법원의 결론: 과세관청이 적용한 구분이 위법하다(파기환송은 그 방향)
[s42] 원문: "분리과세대상토지에 해당한다고 판단하였는바, 이러한 원심의 판단은 정당"

**미증명** (rule_conflict): 영 제18194호(2004. 1. 1.) 전 문언은 "승인을 얻어 취득한 토지"라서 승인 없이 취득한 사실을 넣으면 분리과세가 아니라는 반대 결론이 나온다. 법원은 승인 취득 토지와 달리 취급할 이유가 없다고 했으나 이는 이 사건 토지에 대한 원심 판단(s38~s42)이라 일반 법리로 옮기지 않았다. 과세기준일은 판결에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "이 사건 토지 중 검단변전소 부지를 제외한 나머지 변전소 부지" -/
  f1 : w.facilityOnLand = true
  /-- [s41] 원문: "주무장관의 승인을 얻지 않고 취득한 이 사건 토지" -/
  f2 : w.powerAcq = some .exempt

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    facilityOnLand := true
    powerAcq := some .exempt }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.PropertyClass.Cases.C2006Du2626
