import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1991-01-31 선고 90마892 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_1991-01-31_90마892.md` (sha256 `fee375dda3a90259…`).
문장 대장: `docs/seiz246/ledger/90마892.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C90Ma892

namespace I1

/-!
## 쟁점 90마892-1 — 검증용(사후 검증)

법원의 결론: 송달로 집행이 끝나 더 불복할 수 없다
[s6] 원문: "원심이 이와 같은 견해에 터잡아 이 사건 전부명령의 취소를 구하는 재항고인의 항고를 배척한 것은 정당하고"

**미증명** (no_facts): 이 사건 명령이 채무자와 제3채무자에게 송달되었다는 사실을 일반 법리로만 말하고 이 사건에 관해 따로 인정하지 않았다. 구법이 적용된다는 것은 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "1990.1.13. 법률 제4201호로 민사소송법 제561조, 제563조, 제564조 등이 개정되기 이전에 있어서는, 일단 채권의 압류 및 전부명령이 발부되어 채무자 및 제3채무자에게 적법하게 송달된 때에는 그 전부명령의 적부 여하에 관계없이 그 채권에 대한 강제집행절차는 종료하는 것이고, 그 이후에는 이에 대하여 불복신청을 할 여지는 없게 된다는 것이 당원의 견해이므로(1976.11.27. 자 74마144 결정; 1983.1.26. 자 82마854 결정 참조), 원심이 이와 같은 견해에 터잡아 이 사건 전부명령의 취소를 구하는 재항고인의 항고를 배척한 것은 정당하고" -/
  f1 : w.oldLaw = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldProcedure w := by
  exact Or.inr hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    oldLaw := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C90Ma892
