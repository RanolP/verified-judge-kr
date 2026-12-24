import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2002-05-10 선고 2000두4989 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-05-10_2000두4989.md` (sha256 `05ae675656198640…`).
문장 대장: `docs/cit28/ledger/2000두4989.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2000Du4989

namespace I1

/-!
## 쟁점 2000두4989-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s14] 원문: "원심의 위와 같은 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1993. 8. 20. 소유권이전등기를 경료" -/
  f1 : w.acquired = some 19930820
  /-- [s13] 원문: "이 사건 토지 중 38,444.76㎡(66,116.7㎡－27,671.94㎡)는 기준면적을 초과" -/
  f2 : w.area = some 66116
  /-- [s13] 원문: "38,444.76㎡(66,116.7㎡－27,671.94㎡)는 기준면적을 초과" -/
  f3 : w.baseArea = some 27671
  /-- [s13] 원문: "제3항 제2호의 비업무용 부동산에서 제외된다고 보기 어렵고" -/
  f4 : w.ground = .excessLand

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그 명의로 소유권이전등기를 경료하여 실질적으로 이를 사용·수익할 수 있었던" -/
  a1 : w.titleValid

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Held w ∧ RealtyBody w := by
  exact ⟨ha.a1, by simp [RealtyBody, hf.f4]; exact ⟨66116, hf.f2, 27671, hf.f3, by omega⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquired := some 19930820
    area := some 66116
    baseArea := some 27671
    ground := .excessLand
    titleValid := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000두4989-2 — 보정용

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s24] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "쟁점토지를 원고의 업무에 직접 사용하지 못한 데에" -/
  f1 : w.ground = .unused
  /-- [s23] 원문: "1994, 1995년도 귀속분" -/
  f2 : w.fiscalYear = some 1995

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "쟁점토지를 원고의 업무에 직접 사용하지 못한 데에 '정당한 사유'가 있는 경우에 해당한다" -/
  a1 : w.justified

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ RealtyTarget w := by
  intro h
  exact h.2.2.2.2.1 ⟨hf.f1, ha.a1, 1995, hf.f2, by omega⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .unused
    fiscalYear := some 1995
    justified := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Interest.Cases.C2000Du4989
