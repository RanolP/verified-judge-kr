import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2016-10-27 선고 2016두43091 (양도소득세부과처분취소[이른바 3자간 등기명의신탁 관계에서 소득세법상 주택보유자])

원문: precedent-kr `세무/대법원/대법원_2016-10-27_2016두43091.md` (sha256 `b33ba93f514e06b0…`).
제1심: 서울행정법원 2015-11-12 선고 2015구단52794, precedent-kr `세무/하급심/서울행정법원_2015-11-12_2015구단52794.md` (sha256 `59f06c5cd9180da0…`).
문장 대장: `docs/pit104/ledger/2016두43091.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2016Du43091

namespace I1

/-!
## 쟁점 2016두43091-1 — 검증용(사후 검증)

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s22] 원문: "이 사건 조항에 따라 장기보유 특별공제를 배제하고 중과세율을 적용한 이 사건 처분이 적법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: nominee_house_count
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "이 사건 조항에 따라 장기보유 특별공제를 배제하고 중과세율을 적용한 이 사건 처분" -/
  f1 : w.applied = .multiHouse 3
  /-- [제1심 서울행정법원 2015-11-12 선고 2015구단52794 · b9] 원문: "2009. 2. 20. 양도한 후"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f2 : w.transferDate = some 20090220
  /-- [제1심 서울행정법원 2015-11-12 선고 2015구단52794 · b9] 원문: "○○○○아파트(동, 호수 생략)(이하 ‘이 사건 주택’이라 한다)를 2009. 2. 20. 양도한 후"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f3 : w.asset = .realEstate
  /-- [제1심 서울행정법원 2015-11-12 선고 2015구단52794 · b9] 원문: "○○○○아파트(동, 호수 생략)(이하 ‘이 사건 주택’이라 한다)를 2009. 2. 20. 양도한 후"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f4 : w.housing = true
  /-- [제1심 서울행정법원 2015-11-12 선고 2015구단52794 · b21] 원문: "2006. 5. 24.에는 소외 2 명의의, 2011. 11. 9.에는 원고 명의의 각 소유권이전등기가 경료되어 있다"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f5 : w.nomineeHouse (20060524, 20111109)
  /-- [제1심 서울행정법원 2015-11-12 선고 2015구단52794 · b22] 원문: "2004. 10. 26.에는 소외 3 명의의, 2011. 11. 15.에는 원고 명의의 각 소유권이전등기가 경료되어 있다"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f6 : w.nomineeHouse (20041026, 20111115)

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고가 이 사건 각 매매계약의 당사자로서 이 사건 각 주택을 매수하면서 등기명의만을 명의수탁자들 앞으로 하였고" -/
  a1 : w.trustorIsBuyer

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NomineeMultiHouse w 3 := by
  refine ⟨hf.f3, hf.f4, ha.a1, 20090220, 2, hf.f2, ⟨[(20060524, 20111109), (20041026, 20111115)], by decide, rfl, ?_⟩, Or.inl ⟨rfl, Or.inl ⟨by decide, by decide⟩⟩, by decide⟩
  intro x hx
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hx
  rcases hx with rfl | rfl
  · exact ⟨hf.f5, by decide, by decide⟩
  · exact ⟨hf.f6, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .multiHouse 3
    transferDate := some 20090220
    asset := .realEstate
    housing := true
    nomineeHouse := fun _ => True
    trustorIsBuyer := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2016Du43091
