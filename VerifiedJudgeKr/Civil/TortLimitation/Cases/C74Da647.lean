import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1974-10-22 선고 74다647 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1974-10-22_74다647.md` (sha256 `3dc375ea03ed1c3d…`).
문장 대장: `docs/tort766/ledger/74다647.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C74Da647

namespace I1

/-!
## 쟁점 74다647-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s9] 원문: "이미 원고의 손해배상청구권이 소멸된 것이라고 하지 않을 수 없고"

**미증명** (other): 이 판결의 법리(위법한 농지분배처분은 상환이 끝난 때에 종료되었으므로 그때부터 10년이 지나 시효로 소멸했다)는 대법원 1979. 12. 26. 선고 77다1894, 1895 전원합의체 판결이 74다647 판결을 들어 변경했다. 변경된 법리로는 국가의 위법한 처분을 믿고 부동산을 산 사람의 손해는 그 등기가 말소될 것이 확실시되어 손해가 현실화한 때부터 시효가 진행하는데, 그 시점에 관한 인정사실이 없다. 폐기된 법리로 결론을 끌어내던 증명을 내렸다(2027-01).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건에서 원심이 불법행위라고 본 피고의 위법농지분배처분" -/
  f1 : w.basis = .tort
  /-- [s9] 원문: "이 사건 제소일은 그보다 10년이 경과한 1972.8.17임이 기록상 명백한" -/
  f2 : w.claimDate = some 19720817

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "본건 농지에 대한 상환완료일이 1962.1.22이고" -/
  a1 : w.tortOn 19620122

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19720817
    tortOn := fun d => d = 19620122 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C74Da647
