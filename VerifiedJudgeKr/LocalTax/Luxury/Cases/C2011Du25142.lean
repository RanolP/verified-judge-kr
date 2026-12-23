import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 2013-09-26 선고 2011두25142 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-09-26_2011두25142.md` (sha256 `027475134c58feb0…`).
문장 대장: `docs/lux13/ledger/2011두25142.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C2011Du25142

namespace I1

/-!
## 쟁점 2011두25142-1 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s13] 원문: "원심의 판단은 정당한 것으로 수긍이 간다"

이 판결이 스스로 세운 법리로 증명함: golf_facility
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 3. 31. 법률 제10221호로 전부 개정되기 전의 것) 제104조 제4호" -/
  f1 : w.lawBefore = some 10221
  /-- [s12] 원문: "재산세에 관하여 위 중과세율이 적용되는" -/
  f2 : w.tax = .property
  /-- [s12] 원문: "재산세에 관하여 위 중과세율이 적용되는 회원제 골프장용 건축물" -/
  f3 : w.ground = .golf
  /-- [s12] 원문: "원고가 운영하는 회원제 골프장인" -/
  f4 : w.memberCourse = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "골프장의 용도에 직접 사용되고 있으므로" -/
  a1 : w.golfDirectUse
  /-- [s12] 원문: "회원제 골프장용 건축물에 해당한다고 판단하였다" -/
  a2 : w.object = .building
  /-- [s12] 원문: "이 사건 살수시설은 지방세법 제104조 제4호, 제180조 제2호에 규정된 급·배수시설로서" -/
  a3 : w.facility = true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Heavy w := by
  simp only [Heavy, hf.f3]
  have hL : LawV w 5615 99999 19990101 99991231 := by simp [LawV, inForce, hf.f1]
  refine .propBuilding hf.f2 ha.a2 (by simp [LawV, inForce, hf.f1]) (Or.inr ⟨Or.inr hL, hf.f4, Or.inr ⟨hf.f2, ha.a3, ha.a1⟩, Or.inl (by simp [ha.a2])⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10221
    tax := .property
    ground := .golf
    memberCourse := true
    facility := true
    golfDirectUse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C2011Du25142
