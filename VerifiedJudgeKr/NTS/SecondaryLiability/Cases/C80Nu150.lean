import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1980-09-09 선고 80누150 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1980-09-09_80누150.md` (sha256 `4cd8a17a46a20137…`).
문장 대장: `docs/nts39/ledger/80누150.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C80Nu150

namespace I1

/-!
## 쟁점 80누150-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s10] 원문: "국세기본법 제41조에 규정된 사업 양수인으로서 위 소외 회사에 대한 제 2 차 납세의무자로 단정하였는 바기록에 의하여 검토하건대, 원심의 그 조치를 수긍할 수 있고"

**미증명** (no_facts): 법원은 사업의 포괄적 승계(사업양수인 해당)만 판단했다. 원고 상고 부분의 국세가 양도 당시 이미 양도인에게 부과된 것인지(부과일·양도일), 그 사업에 관한 국세인지, 제2차 납세의무의 납부고지일(조문·시행령 버전을 정하는 사실)을 말하는 구절이 없어 Scope41 w의 Transferee(시행령 버전)·taxOfBusiness·Timing41이 모두 증명되지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "사업의 포괄적 승격이라고 본 원심의 판단은 정당하며" -/
  a1 : w.comprehensive

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    comprehensive := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 80누150-3 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s22] 원문: "이것이 제 2 차 납세의무의 대상이 될 수 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: already_imposed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "이 양도·양수 당시에 있어 양도인에게 부과 된 것도 아니고" -/
  f1 : ∀ d, w.assessDate = some d → w.transferDate < d
  /-- [s22] 원문: "본건 부과처분 중의 법인세 및 방위세는 위에서 본 사업의 양도에 따른 자산의 양도에 대한 과세임이 분명하고" -/
  f2 : w.taxKind = .officialAssessed

theorem holding (w : World) (hf : Findings w) : ¬ Liable41 w := by
  apply not_liable41_of_not_timing
  rintro (⟨_, d, hd, hle⟩ | ⟨_, hfx⟩)
  · exact absurd hle (Nat.not_le.mpr (hf.f1 d hd))
  · simp only [FixedBy, hf.f2] at hfx
    obtain ⟨d, hd, hle⟩ := hfx
    exact absurd hle (Nat.not_le.mpr (hf.f1 d hd))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := 19780101
    assessDate := none
    taxKind := .officialAssessed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.SecondaryLiability.Cases.C80Nu150
