import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1989-11-14 선고 88다카32500 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1989-11-14_88다카32500.md` (sha256 `013fc5c49a490ff4…`).
문장 대장: `docs/tort766/ledger/88다카32500.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C88DaKa32500

namespace I2

/-!
## 쟁점 88다카32500-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s16] 원문: "소론 단기소멸시효 주장을 배척한 것은 위에서 밝힌 법리에 비추어 수긍이 되는 판단이며"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "그로부터 3년 이내에 이 사건 소가 제기되었다" -/
  f2 : ∃ c, w.claimDate = some c ∧ c ≤ 19900313

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "피고가 손해배상청구의 상대방이 된다는 사실을 구체적으로 안 것은 위 항소심판결을 송달받은 1987.3.13. 경이고" -/
  a1 : ∀ d, w.knewWrongdoer d → 19870313 ≤ d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ShortInTime w := by
  obtain ⟨c, hc, hle⟩ := hf.f2
  refine ⟨c, hc, not_done_of_unknown (n := 19870313) (fun e he => ?_) hle⟩
  exact .wrongdoerUnknown (fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le he (ha.a1 e h)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19880101
    knewWrongdoer := fun d => 19870313 ≤ d }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨⟨19880101, rfl, by decide⟩⟩, ⟨fun _ h => h⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C88DaKa32500
