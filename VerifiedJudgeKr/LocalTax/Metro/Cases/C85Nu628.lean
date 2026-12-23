import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1986-02-11 선고 85누628 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-02-11_85누628.md` (sha256 `907456d648c62ada…`).
문장 대장: `docs/metro13/ledger/85누628.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C85Nu628

namespace I1

/-!
## 쟁점 85누628-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s11] 원문: "그 취득등기는 등록세 중과세대상이 되는 부동산등기가 아니라고 판단하고 있는바, 이러한 원심"

**미증명** (no_facts): 법원은 '그 설립·설치·전입 이후의 부동산등기'(AfterScope)에 들지 않는다는 것만 판단했고, 그 부분(¬ AfterScope w)은 부분 증명했다. ¬ Heavy w까지 가려면 설립 등 이전 취득분(BeforeScope, 1984. 4. 6.~의 '관련하여 취득' 가지)도 배제해야 하는데, 판결문에 설립일·취득일·등기일이 없고(취득이 설립 뒤라는 날짜 사실이 없다) 설립과의 관련성(related)에 관한 판단 구절도 없다. 설립·소재지 요건(TriggerMet, PropOk)을 부정하는 사실도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m2] 원문: "구 지방세법시행령 (1985.8.26. 대통령령 제11751호로 개정되기 전의것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 11751
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s11] 원문: "그 취득등기는 등록세 중과세대상이 되는 부동산등기가 아니라고 판단하고 있는바" -/
  f4 : w.tax = .registration

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고가 그 사업에 계속적으로 사용하기 위하여 취득한 것이라고 볼 수 없으므로" -/
  a1 : ¬ w.ownUse
  /-- [s11] 원문: "불량채권의 회수방편으로 그 담보권을 실행하여 경락으로 이 사건 부동산을 일시" -/
  a2 : w.creditPurpose

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ AfterScope w := by
  intro h
  rcases h with ⟨⟨_, ht⟩, _⟩ | ⟨_, ⟨hh, _⟩, _⟩ | ⟨_, _, _, _, ho⟩ | ⟨_, _, _, ho⟩
  · rw [hf.f4] at ht
    cases ht
  · simp [decreeHas, hf.f2] at hh
  · exact ha.a1 ho
  · exact ha.a1 ho

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 11751
    creditPurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C85Nu628
