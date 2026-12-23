import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1992-11-13 선고 92다28365 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1992-11-13_92다28365.md` (sha256 `3dfe98bda412708f…`).
문장 대장: `docs/tort766/ledger/92다28365.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C92Da28365

namespace I2

/-!
## 쟁점 92다28365-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s11] 원문: "그 소멸시효는 위 판결확정일로 부터 진행한다고 인정하였음은 옳고"

**미증명** (no_facts): 판결문에 이 사건 소 제기일(권리행사일)을 말하는 구절이 없어 w.claimDate를 옮길 수 없다. 기산점(판결확정일 1989. 12. 21.)에 관한 판단만 있다. 안 날에 관한 판단 구절도 따로 없다(s11은 '소멸시효는 판결확정일부터 진행한다'고만 한다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 손해배상청구권은 원고가 피고의 불법행위로 인하여 이 사건 토지의 소유권을 취득할 수 없게 됨으로써 입은 손해인바" -/
  f1 : w.basis = .tort
  /-- [s8] 원문: "농지분배사무를 담당하였던 피고 소속 공무원" -/
  f2 : w.debtor ≠ .privateParty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이 판결은 1989.12.21. 확정된 사실을 인정한 다음, 그렇다면 원고는 위 87 가단 2448호사건이 원고 패소로 확정됨으로써 이 사건 토지의 소유권을 확정적으로 취득하지 못하게 되는 손해를 입었고" -/
  a1 : w.tortOn 19891221

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    tortOn := fun d => d = 19891221 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C92Da28365
