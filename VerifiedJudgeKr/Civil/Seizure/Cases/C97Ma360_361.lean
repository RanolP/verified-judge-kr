import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1997-04-28 선고 97마360_361 (채권압류 및 전부명령)

원문: precedent-kr `민사/대법원/대법원_1997-04-28_97마360_361.md` (sha256 `15abd15f9852a355…`).
문장 대장: `docs/seiz246/ledger/97마360_361.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C97Ma360_361

namespace I1

/-!
## 쟁점 97마360_361-1 — 검증용(사후 검증)

법원의 결론: 적법한 항고사유가 아니다
[s7] 원문: "적법한 항고이유가 될 수 없다고 판단한 원심의 결론 부분은 당원의 위 견해에 부합하는 것으로서 정당하다 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 집행채권이 소멸하였다는 항고인의 주장" -/
  f1 : w.ground = some .execClaimGone
  /-- [s7] 원문: "이 사건 채권압류 및 전부명령" -/
  f2 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : ImproperGround w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .execClaimGone
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97마360_361-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s8] 원문: "위 영수증은 민사소송법 제510조 제4호 소정의 변제수령증서에 해당하지 아니한다 할 것이니 위 서류제출의 점을 주장하는 취지의 항고이유도 이유 없다 할 것이고"

**미증명** (rule_gap): 법원은 제출된 영수증이 변제수령증서가 아니어서 항고 재판을 정지할 경우가 아니라고 했다. 규칙에는 정지해야 한다는 긍정 결론(MustSuspend)만 있고, 서류가 제49조 제2호·제4호(구법 제510조)의 서류가 아니라는 사실과 정지하지 않는다는 결론이 없다.
-/

end I2

end VJK.Civil.Seizure.Cases.C97Ma360_361
