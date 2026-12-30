import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2012-12-27 선고 2011두14562 (임야분할신청 거부 처분 취소)

원문: precedent-kr `일반행정/대법원/대법원_2012-12-27_2011두14562.md` (sha256 `d915d099866406f5…`).
문장 대장: `docs/plan48/ledger/2011두14562.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2011Du14562

namespace I1

/-!
## 쟁점 2011두14562-1 — 검증용(사후 검증)

법원의 결론: 개발행위(형질변경 등) 허가를 받아야 하는 행위다
[s10] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있다"

**미증명** (no_facts): 이 사건 임야가 녹지지역에 있다는 사실과 관계 법령의 인허가를 받지 않았다는 사실을 직접 인정한 구절이 없다(s8은 법규정의 해석). 다툰 점인 "조정조서가 허가를 대신하는가"(s9)를 담는 어휘와 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "국토계획법상 토지분할에 관한 개발행위허가" -/
  f1 : w.law = some .land
  /-- [s9] 원문: "이 사건 각 임야를 분할하여" -/
  f2 : w.act = some .split

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    act := some .split }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2011Du14562
