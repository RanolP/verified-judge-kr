import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1978-05-23 선고 78다441 (가압류결정취소)

원문: precedent-kr `민사/대법원/대법원_1978-05-23_78다441.md` (sha256 `7edda74be1962fda…`).
문장 대장: `docs/seiz246/ledger/78다441.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C78Da441

namespace I1

/-!
## 쟁점 78다441-1 — 검증용(사후 검증)

법원의 결론: 존재하지 않는 채권(부분)에서는 집행채권이 소멸하지 않는다
[s9] 원문: "확정적으로 피신청인의 채권이 소멸한 것으로 간주할 수는 없으므로"

**미증명** (rule_gap): 법원은 정지조건부 채권의 전부명령은 조건이 성취할 때 효력이 생기므로 집행채권이 아직 소멸하지 않았다고 보았다. 규칙의 Undischarged는 채권이 없거나 나중에 없는 것으로 확정된 경우만 담고, 조건 성취 전이라는 이유는 담지 않는다. 규칙은 송달 때 변제의 효과가 생긴다는 뒤의 판례(99다70716)를 따르므로 방향이 반대다. 다만 이 판결문에는 송달을 직접 말하는 구절이 없어 규칙이 반대 결론(FromService)까지 내지는 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1977.8.17 신청인이 신청외 서울사법서사 제2합동사무소의 구성원으로서 동사무소로 부터 매월받은 배당금청구채권에 관한 압류 및 전부명령을 받아 집행하였으나" -/
  f1 : w.ordered = some 19770817
  /-- [s8] 원문: "압류 및 전부명령을 받아 집행하였으나" -/
  f2 : w.order = some .transfer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "신청인이 계속 신청외 서울사법서사 제2합동사무소의 구성원으로서 근무하고 또한 위 신청인의 활동으로 배당할 이익이 생기는 것을 정지조건으로 발생하는 채권이라고 할 것이므로" -/
  a1 : w.claim = some .conditional

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    ordered := some 19770817
    claim := some .conditional }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C78Da441
