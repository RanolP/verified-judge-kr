import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2001-09-28 선고 2001도4100 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2001-09-28_2001도4100.md` (sha256 `708d8b2bcc336a87…`).
문장 대장: `docs/copyright/ledger/2001도4100.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2001Do4100

namespace I1

/-!
## 쟁점 2001도4100-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s14] 원문: "원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: karaoke_perf, machine_scope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "사단법인 한국음악저작권협회의 허락을 받지 아니하고" -/
  f1 : w.noDirectLicense
  /-- [s9] 원문: "피고인 경영의 노래방에서 노래반주기 등을 이용하여 고객들로 하여금 위 사단법인 한국음악저작권협회가 관리하는 대중가요 등을 가창케 하였다" -/
  f2 : w.karaokeRoomPlayed
  /-- [s9] 원문: "위 사단법인 한국음악저작권협회가 관리하는" -/
  f3 : w.managedByClaimant

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "사단법인 한국음악저작권협회가 관리하는 대중가요" -/
  a1 : w.workUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : w.makerLicenseCoversPlay ≠ some true → UnlawfulAct w .performance := by
  exact fun h => ⟨.undisputed ha.a1, .managed hf.f3, .karaoke hf.f2, .karaokeOperator hf.f2 hf.f1 h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noDirectLicense := True
    karaokeRoomPlayed := True
    managedByClaimant := True
    workUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001도4100-2 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s18] 원문: "원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: karaoke_perf, machine_scope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "사단법인 한국음악저작권협회의 허락을 받지 아니하고" -/
  f1 : w.noDirectLicense
  /-- [s9] 원문: "피고인 경영의 노래방에서 노래반주기 등을 이용하여 고객들로 하여금 위 사단법인 한국음악저작권협회가 관리하는 대중가요 등을 가창케 하였다" -/
  f2 : w.karaokeRoomPlayed
  /-- [s9] 원문: "위 사단법인 한국음악저작권협회가 관리하는" -/
  f3 : w.managedByClaimant

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "사단법인 한국음악저작권협회가 관리하는 대중가요" -/
  a1 : w.workUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : w.makerLicenseCoversPlay ≠ some true → UnlawfulAct w .performance := by
  exact fun h => ⟨.undisputed ha.a1, .managed hf.f3, .karaoke hf.f2, .karaokeOperator hf.f2 hf.f1 h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noDirectLicense := True
    karaokeRoomPlayed := True
    managedByClaimant := True
    workUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2001Do4100
