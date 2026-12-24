import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2015-02-12 선고 2013두24495 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-02-12_2013두24495.md` (sha256 `0dcd6d032222ddaa…`).
문장 대장: `docs/gift38/ledger/2013두24495.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2013Du24495

namespace I1

/-!
## 쟁점 2013두24495-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s20] 원문: "거래의 관행상 정당한 사유’가 있다고 보기 어렵고"

이 판결이 스스로 세운 법리로 증명함: cause_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "상증세법 제42조 제1항 제3호에 따른 증여이익을 얻었다고 보아" -/
  f1 : w.basis = some .reorg

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "이 사건 신주인수권증권의 양도 당시 위와 같은 거래조건으로는 거래하지 않았을 것이라는 객관적인 사정이 상당한 정도로 증명" -/
  a1 : w.objectivelyAbnormal
  /-- [s21] 원문: "그러한 특별한 사정이 존재한다는 점이 충분히 증명되었다고 보기 어렵다" -/
  a2 : ¬ w.specialCircumstance

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CauseAbsent w := by
  exact ⟨ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .reorg
    objectivelyAbnormal := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2013Du24495
