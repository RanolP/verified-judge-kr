import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2000-07-04 선고 2000다21048 (전부금)

원문: precedent-kr `민사/대법원/대법원_2000-07-04_2000다21048.md` (sha256 `7be963e4191c8ad3…`).
문장 대장: `docs/seiz246/ledger/2000다21048.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2000Da21048

namespace I1

/-!
## 쟁점 2000다21048-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s11] 원문: "과연 피고가 주장하는 노임이 위 구 건설산업기본법 제88조 소정의 압류금지 채권에 해당하는지 여부를 밝혀 보아야 할 것인바"

**미증명** (court_undetermined): 도급금액 중 노임에 상당하는 금액이 있는지, 그것이 압류금지채권에 해당하는지 석명·심리하라고 파기환송했다. 전부명령의 효력에 관한 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1998. 1. 26. 서울지방법원 의정부지원 98카기658, 659호로 채권압류 및 전부명령을 받았고" -/
  f1 : w.ordered = some 19980126
  /-- [s7] 원문: "위 채권압류 및 전부명령은 1998. 1. 30. 피고에게 송달되어" -/
  f2 : w.servedOn = some 19980130
  /-- [s7] 원문: "같은 해 2월 24일 확정된 사실" -/
  f3 : w.final = some true
  /-- [s7] 원문: "공사대금 청구채권 중 금 800,000,000에 대한 채권압류 및 전부명령 신청을 하여" -/
  f4 : w.seized = some 800000000
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.rectified = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위 구 건설산업기본법 제88조 소정의 압류금지 채권에 해당하는지 여부를 밝혀 보아야 할 것" -/
  a1 : w.banInForce = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ServedThird w ∧ Settled w ∧ (w.kind = some .builderWages → Ineffective w) := by
  refine ⟨Or.inl ⟨19980130, by simp [serviceDate, hf.f5, hf.f2]⟩, Or.inl hf.f3, ?_⟩
  intro h
  exact Or.inr (Or.inl (.special h (by simp) ha.a1))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ordered := some 19980126
    servedOn := some 19980130
    final := some true
    seized := some 800000000
    banInForce := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2000Da21048
