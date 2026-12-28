import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 1990-04-10 선고 89누7870 (재직기간소급통산청구부결처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1990-04-10_89누7870.md` (sha256 `a7d0c1ff3e5883c6…`).
문장 대장: `docs/opens65/ledger/89누7870.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C89Nu7870

namespace I1

/-!
## 쟁점 89누7870-1 — 보정용

법원의 결론: 문제된 기간 전부를 재직기간에 합산·산입할 수는 없다
[s9] 원문: "위 부칙 제7조 제2항 소정의 "잡급직원과 전문직원"에는 포함되지 아니한다고 보아야 할 것이다"

**미증명** (other): 순환: 참사·전문위원이 대통령령으로 정하는 임시직원인지, 그래서 부칙의 잡급직원·전문직원에서 빠지는지가 다툰 점이다. 규칙의 `temporaryByDecree`를 고르는 것은 그 점에 대한 법원의 판단(s9)을 사실로 받는 것이어서 전제로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고가 1977.8.10.부터" -/
  f1 : w.periodFrom = some 19770810
  /-- [s7] 원문: "1980.6.30.까지 법제처 소속 구 법제조사위원회의 참사 및 전문위원으로 근무한 기간" -/
  f2 : w.periodTo = some 19800630

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    periodFrom := some 19770810
    periodTo := some 19800630 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C89Nu7870
