import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2007-08-23 선고 2005두13162 (농어촌특별세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-08-23_2005두13162.md` (sha256 `bc8df7a4987b51d6…`).
문장 대장: `docs/metro13/ledger/2005두13162.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2005Du13162

namespace I1

/-!
## 쟁점 2005두13162-1 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s9] 원문: "원심이 들고 있는 위와 같은 사정만으로는 이 사건 부동산 취득에 관한 소유권이전등기가 등록세 중과대상에서 제외된다고 볼 수 없다"

**미증명** (no_facts): 규칙(`AfterScope`, 1985. 8. 26.~ 구 시행령 제102조 제2항)은 2003두7620의 법리에 따라 그 부동산이 당해 법인(본점)과 관계되어 취득되었다는 판단(`w.related`)을 요구하는데, 이 판결에는 그 판단을 말하는 구절이 없다. 대법원은 설립 후 5년 이내 취득이면 본점 이전 여부를 불문하고 중과요건에 해당한다고만 했다. 이 사건 부동산이 본점 소재 건물·토지라는 사실(s8)은 있으나 관계 여부 판단은 사실이 아니어서 전제로 넣지 않았다. `related`를 뺀 나머지 요건(설립, 소재지, 버전, 5년 이내)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2001. 12. 29. 법률 제6549호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 6549
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s9] 원문: "대도시 내 법인 설립 후 5년 이내에 취득하는 부동산에 관한 등기이고" -/
  f4 : w.basis = .metroCorp
  /-- [s9] 원문: "이 사건 부동산 취득에 관한 소유권이전등기가 등록세 중과대상에서 제외된다고 볼 수 없다" -/
  f5 : w.tax = .registration
  /-- [s8] 원문: "2000. 11. 3. 대도시 내인 서울 중구 다동을 본점으로 하여 설립된 하나로종합금융 주식회사" -/
  f6 : w.eventKind = .establishment
  /-- [s8] 원문: "2000. 11. 3. 대도시 내인 서울 중구 다동을 본점으로 하여 설립된 하나로종합금융 주식회사" -/
  f7 : w.eventDate = some 20001103
  /-- [s8] 원문: "2000. 11. 3. 대도시 내인 서울 중구 다동을 본점으로 하여 설립된 하나로종합금융 주식회사" -/
  f8 : w.eventPlace = some .seoul
  /-- [s8] 원문: "중앙종금의 본점 소재지인 서울 강남구 역삼동으로 본점을 이전한 후, 위 본점 소재 건물 및 토지인 이 사건 부동산" -/
  f9 : w.propPlace = some .seoul
  /-- [s8] 원문: "이 사건 부동산에 관하여 2001. 3. 30. 자로 소유권이전등기를 경료한 사실" -/
  f10 : w.regDate = some 20010330

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "하나로종금의 이 사건 부동산 취득은 대도시 내 법인 설립 후 5년 이내에 취득하는 부동산에 관한 등기이고" -/
  a1 : Within5y w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TriggerMet w ∧ PropOk w ∧ OldRegime w ∧ On w 11751 19850826 ∧ Within5y w := by
  refine ⟨?_, ?_, ⟨hf.f4, hf.f5⟩, ⟨?_, Or.inl ⟨20010330, ?_, by decide⟩⟩, ha.a1⟩
  · simp only [TriggerMet, hf.f6]
    exact ⟨.seoul, hf.f8, trivial⟩
  · exact ⟨.seoul, hf.f9, trivial, fun _ => rfl⟩
  · simp [decreeHas, hf.f2]
  · simp [taxDate, hf.f5, hf.f10]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6549
    eventDate := some 20001103
    eventPlace := some .seoul
    propPlace := some .seoul
    regDate := some 20010330
    acqDate := some 20010330 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨⟨20001103, 20010330, rfl, rfl, by decide, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2005Du13162
