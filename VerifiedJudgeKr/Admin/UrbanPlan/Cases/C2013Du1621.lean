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

**미증명** (no_facts): 분할에 관하여 관계 법령에 따른 허가·인가를 받지 않았다고 인정한 구절이 없다(otherPermit). 다툰 점인 "확정판결이 허가를 대신하는가"(s12, s13)를 담는 어휘와 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고들의 국토계획법상 토지분할 허가신청" -/
  f1 : w.law = some .land
  /-- [s15] 원문: "토지분할 허가신청" -/
  f2 : w.act = some .split
  /-- [s15] 원문: "국토계획법상 농림지역 및 관리지역에 속한 이 사건 임야" -/
  f3 : w.zone = some .agriForest ∨ w.zone = some .management

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    act := some .split
    zone := some .management }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2013Du1621
