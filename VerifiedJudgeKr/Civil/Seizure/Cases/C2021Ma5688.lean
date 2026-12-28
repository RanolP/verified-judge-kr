import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2022-04-05 선고 2021마5688 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_2022-04-05_2021마5688.md` (sha256 `4c4cfe8d754d9cef…`).
문장 대장: `docs/seiz246/ledger/2021마5688.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2021Ma5688

namespace I1

/-!
## 쟁점 2021마5688-1 — 검증용(사후 검증)

법원의 결론: 명령을 취소해야 하는 항고사유다
[s11] 원문: "이 사건 채권압류 및 전부명령은 취소되어야 할 것인바"

**미증명** (no_facts): Ground.execBarred는 집행을 불허하는 재판의 정본을 제출했다는 사실을 요구한다. 판결문은 강제집행을 불허하는 취지의 판결이 선고되어 확정된 사실만 인정했고(s10), 그 정본이 제출되었다는 말은 일반 법리(s9)에만 있다. 이 사건에서 제출되었다는 것은 법원이 그 법리를 적용했다는 데서 나오는 추론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "채권자가 2020. 8. 13. 재항고인에 대한 수원지방법원 성남지원 2020가소618542 대여금 사건의 이행권고결정에 기초하여 이 사건 채권압류 및 전부명령을 받은 사실" -/
  f1 : w.ordered = some 20200813
  /-- [s10] 원문: "이 사건 채권압류 및 전부명령에 대해서도 즉시항고 및 재항고를 통하여 다투어 온 사실" -/
  f2 : w.final = some false
  /-- [s10] 원문: "이행권고결정에 기초하여 이 사건 채권압류 및 전부명령을 받은 사실" -/
  f3 : w.order = some .transfer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ordered := some 20200813
    final := some false
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2021Ma5688
