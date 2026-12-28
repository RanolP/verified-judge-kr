import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 2000-06-09 선고 2000다15371 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2000-06-09_2000다15371.md` (sha256 `edc18a490f064e89…`).
문장 대장: `docs/sale573/ledger/2000다15371.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C2000Da15371

namespace I1

/-!
## 쟁점 2000다15371-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s10] 원문: "원심이 이 부분에 관한 피고의 주장을 배척한 것은 결론적으로 정당하다고 할 것이며"

**미증명** (no_facts): 인도일(기산일)과 내용증명우편을 보낸 날이 판결문에 없다. "위 기간이 경과하기 전 … 보수를 요구한 사실"(s10)만 있어 이것을 그대로 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고에게 내용증명우편을 발송하여 이 사건 공사의 하자 및 미시공 부분에 대한 하자를 통지하고 그 보수를 요구한 사실" -/
  f1 : w.basis = some .work
  /-- [s8] 원문: "이 사건 건물에 대한 하자 보수청구" -/
  f2 : w.workKind = some .structure_

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .work
    workKind := some .structure_ }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C2000Da15371
