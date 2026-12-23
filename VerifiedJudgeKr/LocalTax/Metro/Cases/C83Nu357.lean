import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1984-06-12 선고 83누357 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-06-12_83누357.md` (sha256 `20694d24123008bd…`).
문장 대장: `docs/metro13/ledger/83누357.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C83Nu357

namespace I1

/-!
## 쟁점 83누357-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s18] 원문: "직접 그 업무에 사용하기 위하여 취득하는 부동산등기로서 등록세중과세대상이 되는 등기에 해당된다"

**미증명** (no_facts): 판결문에 이 사건 소유권이전등기일이 없다. 그래서 대통령령 제8697호(1977. 9. 20.) 이후 버전인지(`On w 8697 19770920`) 그 전 버전인지를 정할 수 없어 `Scope w`를 끌어낼 수 없다. 분사무소가 어디에서 어디로 옮겼는지, 부동산이 어디에 있는지 말하는 인정사실 구절도 없어 `TriggerMet`·`PropOk`도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m2] 원문: "동법시행령(1981.12.31 대통령령 10663호로써 개정전) 제102조 제2항" -/
  f2 : w.decreeBefore = some 10663
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s17] 원문: "위 지방세법 제138조 제1항 제3호 및" -/
  f4 : w.basis = .metroCorp
  /-- [s18] 원문: "등록세중과세대상이 되는 등기에 해당된다" -/
  f5 : w.tax = .registration
  /-- [s16] 원문: "원고 회사의 분사무소 이전후 5년 이내에 한 이 사건 부동산에 관한 소유권이전등기는" -/
  f6 : w.eventKind = .relocation

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고 회사의 분사무소 이전후 5년 이내에 한 이 사건 부동산에 관한 소유권이전등기는" -/
  a1 : Within5y w
  /-- [s15] 원문: "이 사건 부동산은 원고가 그 목적사업의 수행을 위하여 필요적으로 소요되는 시설물로서 계속적이고 고정적으로 직접 그 목적사업에 사용하는 고정재산적 성질을 가지는 부동산이라고 할 것이므로" -/
  a2 : w.ownUse

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : OldRegime w ∧ Off w 11751 19850826 ∧ decreeHas w 8697 ∧ Within5y w ∧ w.ownUse := by
  exact ⟨⟨hf.f4, hf.f5⟩, Or.inl (by simp [decreeLacks, hf.f2]), by simp [decreeHas, hf.f2], ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 10663
    eventKind := .relocation
    eventDate := some 19780101
    acqDate := some 19800101
    ownUse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨⟨19780101, 19800101, rfl, rfl, by decide, by decide⟩, trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C83Nu357
