import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2014-07-10 선고 2013두7025 (도시계획시설사업시행자지정및실시계획인가취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-07-10_2013두7025.md` (sha256 `5e0c03fffde4a520…`).
문장 대장: `docs/plan48/ledger/2013두7025.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2013Du7025

namespace I1

/-!
## 쟁점 2013두7025-1 — 보정용

법원의 결론: 시행자 지정의 소유·동의 요건을 갖추지 못했다
[s11] 원문: "원심의 위와 같은 판단은 수긍할 수 있고"

**미증명** (no_facts): 원고 자신이 소유한 면적 비율을 적은 구절이 없다. s30의 약 75%는 원고의 대표자 또는 특수관계인이 소유한 비율이라 `ownShare`로 옮길 수 없고, s10·s11은 소유 요건을 갖추지 못했다는 결론만 말한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "국토계획법 시행령 제96조 제2항에 의한 사업시행자 지정 요건의 미충족" -/
  f1 : w.law = some .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013두7025-2 — 보정용

법원의 결론: 시행자 지정의 소유·동의 요건을 갖추지 못했다
[s16] 원문: "공유자들 각각을 토지 소유자로 산정하여 동의요건 충족 여부를 판단한 것은 정당하고"

**미증명** (no_facts): 지정 처분 당시의 동의자 수와 토지 소유자 총수를 적은 구절이 없다. s27(공유자 수가 늘어 동의요건이 충족되지 못함)과 s30(한 명의 동의만 더 얻으면 충족)은 수를 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "국토계획법 시행령 제96조 제2항에 의한 사업시행자 지정 요건의 미충족" -/
  f1 : w.law = some .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.UrbanPlan.Cases.C2013Du7025
