import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1986-09-23 선고 86누361 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-23_86누361.md` (sha256 `a7851e7ac1bcf6b3…`).
문장 대장: `docs/inh60/ledger/86누361.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C86Nu361

namespace I1

/-!
## 쟁점 86누361-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s29] 원문: "같은 취지에서 소론의 주장을 배척한 원심판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: pledge_at_base
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "이 사건 상속개시 당시(82.4.2)" -/
  f2 : w.cause = .inheritance
  /-- [s9] 원문: "이 사건 상속개시 당시(82.4.2)" -/
  f3 : w.baseDate = 19820402
  /-- [s17] 원문: "이 사건에서 문제된 상속재산(부산진구 부전동 194-7 대 403평방미터)" -/
  f4 : w.asset = .land
  /-- [s17] 원문: "13개의 근저당권설정등기가 상속개시당시에 마쳐져 있었고" -/
  f5 : w.pledge = some .standing
  /-- [s17] 원문: "채권최고액의 합계 360,000,000원이 되는 13개의 근저당권설정등기" -/
  f6 : w.claimMax = some 360000000
  /-- [s17] 원문: "그 과세시가표준액이 위 채권최고액의 합계액에 미치지 못한다면" -/
  f7 : ∃ o, w.ordinaryValue = some o ∧ o < 360000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "상속개시당시에 공동저당권이 설정된 재산이라고는 볼 수 없을 것이니" -/
  a1 : ∀ d, w.jointSince = some d → w.baseDate < d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ClaimTotalGoverns w := by
  obtain ⟨o, ho, hlt⟩ := hf.f7
  refine ⟨⟨Or.inl (by simp [OldLaw, hf.f1]), _, hf.f5, trivial⟩, ?_, _, o, hf.f6, ho, hlt⟩
  rintro ⟨d, hd, hle⟩
  exact absurd hle (Nat.not_le.mpr (ha.a1 d hd))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19820402
    asset := .land
    pledge := some .standing
    claimMax := some 360000000
    ordinaryValue := some 100000000
    jointSince := some 19820710 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C86Nu361
