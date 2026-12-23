import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1990-11-13 선고 90다카17153 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_1990-11-13_90다카17153.md` (sha256 `6eeaf0f45a1d9b78…`).
문장 대장: `docs/tort766/ledger/90다카17153.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C90DaKa17153

namespace I2

/-!
## 쟁점 90다카17153-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s36] 원문: "원고의 이 사건 불법행위를 원인으로 한 손해배상청구권 역시 위 제소일로부터 3년의 소멸시효기간이 경과함으로 인하여 소멸하였다 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "원고의 이 사건 불법행위를 원인으로 한 손해배상청구권" -/
  f1 : w.basis = .tort
  /-- [s11] 원문: "1988.7.25.에 제기된 이 사건 소는" -/
  f2 : w.claimDate = some 19880725

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s36] 원문: "적어도 위 소송을제기한 1984.7.18.경에는 강박상태에서 벗어나 있었다고 봄이 상당하므로 그로부터 3년의 제척기간이 경과함으로써 원고의 취소권은 소멸하였다 할 것이고, 또한 원고가 강박상태에서 벗어난 무렵에는 피고들의 위와 같은 강박행위가 위법한 것임을 알고 이를 이유로 손해배상청구소송을 제기할 수 있었다 할것이어서" -/
  a1 : ∃ k, w.knewOn k ∧ k ≤ 19840731

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  obtain ⟨k, hk, hle⟩ := ha.a1
  exact lapsed_of_short w (short_lapsed_intro w k 19880725 hf.f1 hk hf.f2 (addYears_lt_of_le hle (by decide)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19880725
    knewOn := fun d => d = 19840718 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨⟨19840718, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C90DaKa17153
