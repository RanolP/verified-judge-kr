import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1989-09-12 선고 89누978 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-09-12_89누978.md` (sha256 `bea02b6f25a7248f…`).
문장 대장: `docs/metro13/ledger/89누978.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C89Nu978

namespace I1

/-!
## 쟁점 89누978-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s19] 원문: "같은법시행령 제102조 제2항 소정의 등록세중과대상에 해당한다 할 것이므로 같은 취지의 원심판단은 정당하고"

**미증명** (no_facts): (1) 구 시행령 제102조 제2항(1985. 8. 26.~)의 설치 이후 5년 이내 취득분은 규칙상 당해 지점과 관계되어 취득한 부동산등기여야 하는데(2003두7620의 법리, `w.related`), 이 판결은 '5년 이내에 취득하는 일체의 부동산등기'라는 견해(s12)로 판단했고 이 사건 부동산이 그 지점과 관계되어 취득되었다는 구절이 없다. (2) 직매장(지점)의 소재지와 이 사건 부동산의 소재지를 말하는 인정사실 구절이 없다(서울 종로구 서린동은 이전한 본점의 소재지다). (3) 부동산의 등기일·취득일이 없어 시행령 버전(`On w 11751 19850826`)도 날짜로 끌어낼 수 없다. 그래서 `TriggerMet w`, `PropOk w`, `Scope w` 어느 것도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s17] 원문: "위 법 제138조 제1항 제3호 소정의 지점으로 설치되었다고 보여지고" -/
  f4 : w.basis = .metroCorp
  /-- [s19] 원문: "등록세중과대상에 해당한다 할 것이므로" -/
  f5 : w.tax = .registration
  /-- [s9] 원문: "그후 1987.7.1. 비로소 지점으로 설치된 것이라고 판단하였는 바" -/
  f6 : w.eventKind = .branch
  /-- [s9] 원문: "소공세무서로부터 위 직매장에 대하여 별도로 사업자등록번호를 부여받아" -/
  f8 : w.branchRegistered = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "위 법 제138조 제1항 제3호 소정의 지점으로 설치되었다고 보여지고" -/
  a1 : BranchOk w
  /-- [s17] 원문: "그로부터 5년 이내에 원고가 이 사건 부동산을 취득하여 등기하였음이 분명하니" -/
  a2 : Within5y w
  /-- [s9] 원문: "그후 1987.7.1. 비로소 지점으로 설치된 것이라고 판단하였는 바" -/
  a3 : w.eventDate = some 19870701

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    eventDate := some 19870701
    acqDate := some 19880101
    branchRegistered := some true
    branchSubstance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨by simp [BranchOk, model, World.base], ⟨19870701, 19880101, rfl, rfl, by decide, by decide⟩, by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C89Nu978
