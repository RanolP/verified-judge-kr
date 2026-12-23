import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1986-03-11 선고 85누659 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-03-11_85누659.md` (sha256 `cc18fd29f429720e…`).
문장 대장: `docs/metro13/ledger/85누659.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C85Nu659

namespace I1

/-!
## 쟁점 85누659-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s10] 원문: "같은 취지에서 피고의 이 사건 등록세부과 처분을 위법이라고 판시한 원심조치는 정당하고"

**미증명** (no_facts): 판결문에 적용 시행령의 개정 표기(제11751호 전의 것)와 부동산 등기일·취득일·법인 설립일이 없다. 그래서 1985. 8. 26. 이후 갈래(용도 불문, 관계 요건)와 설립 이전 취득분 갈래를 닫지 못해 ¬ Scope w에 이르지 못한다. 대여 기간(1983.1.27~1984.6.8)은 취득일·등기일이 아니고, 원심 선고일로 등기 시점을 짐작하지 않았다. 옮길 수 있는 것은 '그 사업에 사용하기 위한 취득이 아니다'라는 판단뿐이고, 이것만으로는 규칙이 더하는 부분 결론이 없어 부분 증명도 두지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [m1] 원문: "지방세법 제138조 제1항 제3호" -/
  f4 : w.basis = .metroCorp
  /-- [s10] 원문: "피고의 이 사건 등록세부과 처분" -/
  f5 : w.tax = .registration

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고는 원고의 업무에 사용하기 위하여 이를 취득한 것이 아니라 불량채권의 회수방편으로 이를 일시취득한 것이므로" -/
  a1 : ¬ w.ownUse

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C85Nu659
