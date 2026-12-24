import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2002-11-13 선고 2001두4689 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-11-13_2001두4689.md` (sha256 `3223a825f211a422…`).
문장 대장: `docs/nts48/ledger/2001두4689.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2001Du4689

namespace I2

/-!
## 쟁점 2001두4689-2 — 보정용

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s15] 원문: "그 의무해태에 정당한 사유가 있다고 하기 어려우며"

**미증명** (rule_gap): 다툼: 손익 귀속시기를 원고 나름으로 해석한 것이 단순한 부지·오해인가, 견해 대립이 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. 원심의 정당한 사유 인정(s14)은 파기되어 전제로 쓸 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "법인세 과세표준신고를 잘못 하였으나" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C2001Du4689
