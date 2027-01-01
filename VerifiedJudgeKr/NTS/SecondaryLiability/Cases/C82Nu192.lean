import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1982-12-14 선고 82누192 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-12-14_82누192.md` (sha256 `b332c64efb865731…`).
문장 대장: `docs/nts39/ledger/82누192.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C82Nu192

namespace I1

/-!
## 쟁점 82누192-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s16] 원문: "원고의 청구를 배척한 원심조치는 정당하고"

**미증명** (no_facts): 조문 버전을 정할 구절이 없다. 판결문에 "개정되기 전의 것" 표기가 없고 원고에 대한 제2차 납세의무 납부고지일도 적혀 있지 않아 Pre1993 w(법률 제4672호 전)와 Decree2019Off w(대통령령 제29534호 전)가 증명되지 않는다(선고일은 쓰지 않는다). 포괄 승계, 그 사업에 관한 국세, 양도 당시 이미 부과라는 요건만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s16] 원문: "원고는 1977.8.2 소외 아성사진공업주식회사로부터 위 회사가 경영하던 경기도 시흥군 소래면 은행리 248의 15소재 감광지 필림등 제조업장의 그 제조업에 제공되는 재산전부에 해당하는 대지 2,283평 본공장 355평 및 부속건물 17평 5홉과 기계시설, 집기 비품일체를 금 82,000,000원에 양수하고" -/
  f3 : w.transferDate = 19770802
  /-- [s16] 원문: "(1) 내지 (4)및 (7),(8) 각항 기재 국세는 이 사건 사업양도 당시 이미 부과" -/
  f4 : ∃ d, w.assessDate = some d ∧ d ≤ w.transferDate

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고는 위 사업장의 사업에 관한 모든 권리의무를 포괄적으로 승계한" -/
  a1 : w.comprehensive
  /-- [s16] 원문: "사업을 영위함에 있어 발생한 국세임이 명백하여" -/
  a2 : w.taxOfBusiness

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.comprehensive ∧ w.taxOfBusiness ∧ ∃ d, w.assessDate = some d ∧ d ≤ w.transferDate := by
  exact ⟨ha.a1, ha.a2, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := 19770802
    assessDate := some 19770101
    comprehensive := True
    taxOfBusiness := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 82누192-2 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s18] 원문: "이는 제2차 납세의무의 대상이 될 수 없다고 판시하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고는 1977.8.2 소외 아성사진공업주식회사로부터 위 회사가 경영하던 경기도 시흥군 소래면 은행리 248의 15소재 감광지 필림등 제조업장의 그 제조업에 제공되는 재산전부에 해당하는 대지 2,283평 본공장 355평 및 부속건물 17평 5홉과 기계시설, 집기 비품일체를 금 82,000,000원에 양수하고" -/
  f1 : w.transferDate = 19770802
  /-- [s18] 원문: "그 사업을 양수한 후에 발생한 원인에 의하여 위 소외 회사에 부과된 세금" -/
  f2 : ∀ d, w.assessDate = some d → w.transferDate < d
  /-- [s18] 원문: "(5),(6) 기재 법인세와 그에 따른 방위세중 이 사건 고정재산매각익금 금 55,157,197원에 대응하는 세액과 이 사건 토지양도차익에 대한 특별부가세액" -/
  f3 : w.taxKind = .officialAssessed

theorem holding (w : World) (hf : Findings w) : ¬ Liable41 w := by
  apply not_liable41_of_not_timing
  rintro (⟨_, d, hd, hle⟩ | ⟨_, hfx⟩)
  · exact absurd hle (Nat.not_le.mpr (hf.f2 d hd))
  · simp only [FixedBy, hf.f3] at hfx
    obtain ⟨d, hd, hle⟩ := hfx
    exact absurd hle (Nat.not_le.mpr (hf.f2 d hd))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := 19770802
    assessDate := none
    taxKind := .officialAssessed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C82Nu192
