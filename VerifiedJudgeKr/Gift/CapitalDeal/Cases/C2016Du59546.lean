import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2019-04-11 선고 2016두59546 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-04-11_2016두59546.md` (sha256 `1500deb1d130fc80…`).
문장 대장: `docs/gift38/ledger/2016두59546.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2016Du59546

namespace I1

/-!
## 쟁점 2016두59546-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s55] 원문: "제40조 제1항 제2호 및 제3호, 제42조 제1항 제3호를 각 적용하여 증여세를 과세할 수 없다"

**미증명** (rule_gap): 쟁점은 일련의 거래가 법 제2조 제4항의 우회거래이거나 제40조 제1항과 유사한 거래인지다. 둘 다 평가 판단이고, 법원의 "우회거래라고 볼 수 없다·유사하다고 보기 어렵다"를 전제로 받으면 결론의 반복이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "제40조 제1항 제2호 및 제3호에 규정된 증여세 과세대상" -/
  f1 : w.basis = some .convertible
  /-- [s13] 원문: "원고는 2009. 12. 30. 한양증권으로부터" -/
  f2 : w.acquiredFromIssuer = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .convertible
    acquiredFromIssuer := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016두59546-2 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s54] 원문: "거래의 관행상 정당한 사유’가 있다고 보아야 한다"

**미증명** (no_facts): 제42조 제3항의 적용 제외는 특수관계가 없는 자 사이의 거래에만 미친다. 원고와 신주인수권 양도인(한양증권) 사이에 특수관계가 없다고 말하는 구절이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "제42조 제1항 제3호에 규정된 증여세 과세대상" -/
  f1 : w.basis = some .reorg

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s54] 원문: "거래의 관행상 정당한 사유’가 있다고 보아야 한다" -/
  a1 : w.justCause

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .reorg
    justCause := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2016Du59546
