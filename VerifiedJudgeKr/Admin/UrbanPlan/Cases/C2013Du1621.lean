import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2013-07-11 선고 2013두1621 (토지분할신청 불허가처분 취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-07-11_2013두1621.md` (sha256 `46b305b22a95cd0b…`).
문장 대장: `docs/plan48/ledger/2013두1621.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2013Du1621

namespace I1

/-!
## 쟁점 2013두1621-1 — 보정용

법원의 결론: 개발행위(형질변경 등) 허가를 받아야 하는 행위다
[s16] 원문: "원심이 이처럼 판단한 것은 정당하고"

**미증명** (no_facts): 관계 법령의 인허가를 받지 않았다는 구절(otherPermit)이 없다. 확정판결이 있어도 국토계획법에서는 허가가 면제되지 않는다는 것만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고들의 국토계획법상 토지분할 허가신청" -/
  f1 : w.law = some .land
  /-- [s15] 원문: "토지분할 허가신청" -/
  f2 : w.act = some .split
  /-- [s15] 원문: "국토계획법상 농림지역 및 관리지역에 속한 이 사건 임야" -/
  f3 : w.zone = some .agriForest ∨ w.zone = some .management
  /-- [s15] 원문: "공유물분할 판결을 받아 그 판결이 확정된 사정" -/
  f4 : w.byJudgment = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ JudgmentSplit w := by
  intro h
  exact absurd (hf.f1.symm.trans h.1) (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    act := some .split
    zone := some .management
    byJudgment := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2013Du1621
