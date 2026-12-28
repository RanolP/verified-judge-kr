import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1990-11-23 선고 90다카25246 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_1990-11-23_90다카25246.md` (sha256 `258c6be9170eb627…`).
문장 대장: `docs/prov288/ledger/90다카25246.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C90DaKa25246

namespace I1

/-!
## 쟁점 90다카25246-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s8] 원문: "가압류는 보전의 필요성이 소멸되었다고 볼 것"

**미증명** (no_facts): 신청인이 사정변경을 사유로 들었다는 구절이 없고, 본집행을 하지 못할 장애 등 다른 사정이 없다(¬ obstacle)는 구절도 없다. 보전의 필요성이 소멸했다는 s8의 판단에서 장애가 없다는 전제를 읽어 내면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "가압류채권자가 본안소송에서 승소판결을 받아 확정된 후, 가압류채무자가 그 본안판결에 대하여 재심의 소를 제기하였으나 재심의 소를 각하한 판결이 확정되고도 5개월이 지나도록, 가압류채권자가 본집행에 착수하지 않고 있었다면" -/
  f1 : w.circumstance = some .titleUnused
  /-- [s8] 원문: "가압류채권자가 본집행에 착수하지 않고 있었다면" -/
  f2 : w.measure = some .attachment
  /-- [m1] 원문: "민사소송법 제697조 , 제706조" -/
  f3 : w.citedAct = some .procedure

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    circumstance := some .titleUnused
    measure := some .attachment
    citedAct := some .procedure }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C90DaKa25246
