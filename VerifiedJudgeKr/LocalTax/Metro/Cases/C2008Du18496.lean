import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2011-06-10 선고 2008두18496 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-06-10_2008두18496.md` (sha256 `145b665f73e5ed36…`).
문장 대장: `docs/metro13/ledger/2008두18496.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2008Du18496

namespace I1

/-!
## 쟁점 2008두18496-1 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s12] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: branch_staff
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2005. 12. 31. 법률 제7843호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 7843
  /-- [m1] 원문: "구 지방세법 시행령(2008. 2. 29. 대통령령 제20708호로 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 20708
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s10] 원문: "대도시 내에서의 지점 등의 설치에 따른 부동산등기에 해당한다는 이유로 그 등록세를 중과한 이 사건 부과처분을 한 사실" -/
  f4 : w.basis = .metroCorp
  /-- [s10] 원문: "그 등록세를 중과한 이 사건 부과처분을 한 사실" -/
  f5 : w.tax = .registration
  /-- [s10] 원문: "이 사건 부동산 중 숙박시설 부분에 원고의 분사무소가 새롭게 설치된 것으로 보아" -/
  f6 : w.eventKind = .branch
  /-- [s10] 원문: "그 소재지를 서울 강북구 (주소 3 생략)으로 각 변경하고" -/
  f7 : w.eventPlace = some .seoul
  /-- [s10] 원문: "서울 서대문구 (주소 2 생략)을 소재지로 한 사업자등록에 관하여 그 사업자명을 호텔의 이름을 딴 ‘재단법인 ○○○○○○○○○’로, 그 소재지를 서울 강북구 (주소 3 생략)으로 각 변경하고 업종에 호텔업·한식업·외환교환업을 추가하는 내용의 사업자등록정정을 한 다음" -/
  f8 : w.branchRegistered = some true
  /-- [s10] 원문: "서울 강북구 (주소 3 생략) 등 토지 및 그 지상의 각 건물(이하 위 각 토지와 건물을 합하여 ‘이 사건 부동산’이라 한다)을 매수하여" -/
  f9 : w.propPlace = some .seoul

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고가 이 사건 부동산 중 숙박시설 부분에 관하여 각종 물적 설비를 갖추고 에이치티씨의 직원들을 지휘·감독함으로써 그 인적 설비까지 갖추어 호텔업 등의 사업을 계속적으로 행하였다고 봄이 상당하다" -/
  a1 : w.branchSubstance
  /-- [s11] 원문: "원고가 그곳에 분사무소를 실질적으로 새롭게 설치하였다고 보아" -/
  a2 : w.branchIsMovedHq = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : TriggerMet w := by
  simp only [TriggerMet, hf.f6]
  exact ⟨⟨.seoul, hf.f7, trivial⟩, ⟨ha.a1, Or.inl hf.f8⟩, by simp [ha.a2]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7843
    decreeBefore := some 20708
    eventKind := .branch
    eventPlace := some .seoul
    branchRegistered := some true
    propPlace := some .seoul
    branchSubstance := True
    branchIsMovedHq := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2008Du18496
