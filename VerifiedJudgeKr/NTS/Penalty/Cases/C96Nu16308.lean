import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1998-11-27 선고 96누16308 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-11-27_96누16308.md` (sha256 `7c275e0fb03f11c3…`).
문장 대장: `docs/nts48/ledger/96누16308.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C96Nu16308

namespace I3

/-!
## 쟁점 96누16308-3 — hold-out(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s16] 원문: "원심의 판단은 정당하고"

**미증명** (rule_gap): 다툼: 평가방법 등을 알지 못해 과소신고한 것이 단순한 법률의 부지·오해에 불과한가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. "단순한 법률의 부지나 오해에 불과"는 성격 판단 자체가 결론이다. 평가차이 제외규정이 적용되지 않는 것만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "1991. 4. 30.에 상속이 개시된" -/
  f1 : w.inheritanceOpened = some 19910430

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ ValuationExclusionApplies w := by
  rintro ⟨d, hd, hle⟩
  rw [hf.f1] at hd
  cases hd
  exact absurd hle (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    inheritanceOpened := some 19910430 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Penalty.Cases.C96Nu16308
