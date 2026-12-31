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

이 판결이 스스로 세운 법리로 증명함: rescinded_holding
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1993. 8. 20. 소유권이전등기를 경료" -/
  f1 : w.acquired = some 19930820
  /-- [s13] 원문: "이 사건 토지 중 38,444.76㎡(66,116.7㎡－27,671.94㎡)는 기준면적을 초과" -/
  f2 : w.area = some 66116
  /-- [s13] 원문: "38,444.76㎡(66,116.7㎡－27,671.94㎡)는 기준면적을 초과" -/
  f3 : w.baseArea = some 27671
  /-- [s13] 원문: "제3항 제2호의 비업무용 부동산에서 제외된다고 보기 어렵고" -/
  f4 : w.ground = .excessLand
  /-- [s13] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제18조의3" -/
  f5 : w.lawBefore = some 5581
  /-- [s9] 원문: "광주광역시로부터 토지사용승낙을 받고 그 명의로 소유권이전등기를 경료하여" -/
  f6 : w.couldUse = true
  /-- [s9] 원문: "1995. 9. 21. 쟁점토지에 대한 원고 명의의 소유권이전등기를 말소하여 이를 광주광역시에 반환한 사실" -/
  f7 : w.disposed = some 19950921

theorem holding (w : World) (hf : Findings w) : Held w ∧ RealtyBody w := by
  refine ⟨Or.inr ⟨hf.f6, 19930820, 19950921, hf.f1, hf.f7, by decide⟩, ?_⟩
  simp only [RealtyBody, hf.f4]
  exact Or.inl ⟨Or.inr ⟨5581, hf.f5, by decide⟩, ⟨66116, 27671, hf.f2, hf.f3, by omega⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquired := some 19930820
    area := some 66116
    baseArea := some 27671
    ground := .excessLand
    lawBefore := some 5581
    couldUse := true
    disposed := some 19950921 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000두4989-2 — 보정용

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s24] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

**미증명** (rule_gap): 다툼인 '정당한 사유'를 전제로 받아야 성립한다(순환). 토지 일부 반환·착공 노력에서 정당한 사유를 끌어내는 규칙이 없다.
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
