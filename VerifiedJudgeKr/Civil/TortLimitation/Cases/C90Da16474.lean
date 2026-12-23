import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1991-02-22 선고 90다16474 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1991-02-22_90다16474.md` (sha256 `effce49342a9a625…`).
문장 대장: `docs/tort766/ledger/90다16474.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C90Da16474

namespace I2

/-!
## 쟁점 90다16474-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s19] 원문: "원고의 위 손해배상청구권은 이미 소멸시효의 완성에 따라 소멸되었다고 하지 않을 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고의 불법행위로 인한 원고의 손해배상청구권은" -/
  f1 : w.basis = .tort
  /-- [s19] 원문: "1988.9.3. 이 사건 소송이 제기되었음은 원심이 적법하게 확정한 바이므로" -/
  f2 : w.claimDate = some 19880903

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "원고의 손해는 1973.7.4.의 환지처분의 공고에 의하여 원고의 종전토지에 대한 소유권이 소멸되게 되는 같은 날이 종료한 때 발생하였다고 할 것인즉" -/
  a1 : w.tortOn 19730704

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  exact lapsed_of_long w (long_lapsed_of_ten w 19730704 19880903 hf.f1 ha.a1 hf.f2 (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19880903
    tortOn := fun d => d = 19730704 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C90Da16474
