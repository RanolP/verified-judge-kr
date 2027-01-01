import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2004-09-03 선고 2003두6566 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-09-03_2003두6566.md` (sha256 `8b64dd33bcc8291f…`).
문장 대장: `docs/metro13/ledger/2003두6566.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2003Du6566

namespace I1

/-!
## 쟁점 2003두6566-1 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s8] 원문: "소외 4 회사의 이 사건 부동산취득 등기는 구 지방세법(1998. 12. 31. 법률 제5615호로 개정되기 전의 것) 제138조 제1항 제3호 후단 소정의 등록세 중과세 대상에 해당한다고 판시하였다"

**미증명** (no_facts): 구 시행령 제102조 제2항(1985. 8. 26.~)의 설치 이후 5년 이내 취득분은 규칙상 당해 지점과 관계되어 취득한 부동산등기여야 하는데(2003두7620의 법리, `w.related`), 이 판결문에는 이 사건 부동산이 그 지점과 관계되어 취득되었다는 판단 구절이 없다('주유소에 인접', '합병과는 무관하게'라는 사실뿐). 그래서 `Scope w`와 `Heavy w`를 끌어낼 수 없다. 지점 설치(`TriggerMet w`)와 부동산 소재지(`PropOk w`)만 부분 증명했고, 그것도 '지점이라 할 것'이라는 법원 판단(`BranchOk w`)을 전제로 받았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "구 지방세법(1998. 12. 31. 법률 제5615호로 개정되기 전의 것) 제138조 제1항 제3호 후단" -/
  f1 : w.lawBefore = some 5615
  /-- [m1] 원문: "구 지방세법시행령(1998. 12. 31. 대통령령 제15982호로 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 15982
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s8] 원문: "제138조 제1항 제3호 후단 소정의 등록세 중과세 대상에 해당한다고 판시하였다" -/
  f4 : w.basis = .metroCorp
  /-- [s8] 원문: "제138조 제1항 제3호 후단 소정의 등록세 중과세 대상에 해당한다고 판시하였다" -/
  f5 : w.tax = .registration
  /-- [s8] 원문: "1996. 3. 7. 및 1998. 3. 27. 위 △△주유소에 인접하고 대도시 내에 소재하는 인천 부평구 (주소 2 생략) 대 193.2㎡, (주소 3 생략) 대 357㎡ 등 이 사건 부동산을 위 합병과는 무관하게 소외 1, 소외 2로부터 취득하여 그 소유권이전등기를 마친 사실" -/
  f6 : w.regDate = some 19960307
  /-- [s8] 원문: "위 △△주유소는 소외 4 회사가 대도시 내에 1994. 11. 1. 설치한 지점이라 할 것이고" -/
  f7 : w.eventKind = .branch
  /-- [s8] 원문: "위 △△주유소는 소외 4 회사가 대도시 내에 1994. 11. 1. 설치한 지점이라 할 것이고" -/
  f8 : w.eventDate = some 19941101
  /-- [s8] 원문: "위 △△주유소는 소외 4 회사가 대도시 내에 1994. 11. 1. 설치한 지점이라 할 것이고" -/
  f9 : w.eventPlace = some .capital
  /-- [s8] 원문: "대도시 내에 소재하는 인천 부평구 (주소 2 생략) 대 193.2㎡, (주소 3 생략) 대 357㎡ 등 이 사건 부동산" -/
  f10 : w.propPlace = some .capital
  /-- [판결문 전체] 해당 표기가 없다. -/
  f11 : w.branchIsMovedHq = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f12 : w.branchMoved = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "위 △△주유소는 소외 4 회사가 대도시 내에 1994. 11. 1. 설치한 지점이라 할 것이고" -/
  a1 : BranchOk w
  /-- [s8] 원문: "위 △△주유소의 영업을 시작한 때로부터 5년 이내인 1996. 3. 7. 및 1998. 3. 27. 위 △△주유소에 인접하고 대도시 내에 소재하는 인천 부평구 (주소 2 생략) 대 193.2㎡, (주소 3 생략) 대 357㎡ 등 이 사건 부동산을 위 합병과는 무관하게 소외 1, 소외 2로부터 취득하여 그 소유권이전등기를 마친 사실" -/
  a2 : Within5y w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TriggerMet w ∧ PropOk w := by
  have hin : InMetro w .capital :=
    Or.inr ⟨by simp [decreeHas, hf.f2], Or.inl ⟨19960307, by simp [taxDate, hf.f5, hf.f6], by decide⟩⟩
  refine ⟨?_, ⟨.capital, hf.f10, hin, ?_⟩⟩
  · simp only [TriggerMet, hf.f7]
    exact ⟨⟨.capital, hf.f9, hin⟩, ha.a1, by simp [MovedHqNotBranch, hf.f11], by simp [MovedBranchNotNew, hf.f12]⟩
  · intro hd
    have h := hd.1
    rw [hf.f7] at h
    cases h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5615
    decreeBefore := some 15982
    regDate := some 19960307
    acqDate := some 19960307
    eventKind := .branch
    eventDate := some 19941101
    eventPlace := some .capital
    propPlace := some .capital
    branchSubstance := True
    branchRegistered := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨by simp [BranchOk, model, World.base], ⟨19941101, 19960307, rfl, rfl, by decide, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2003Du6566
