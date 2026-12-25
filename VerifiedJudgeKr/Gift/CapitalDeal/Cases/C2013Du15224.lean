import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2015-10-29 선고 2013두15224 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-10-29_2013두15224.md` (sha256 `d87edaba28b6e8b8…`).
문장 대장: `docs/gift38/ledger/2013두15224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2013Du15224

namespace I1

/-!
## 쟁점 2013두15224-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s36] 원문: "증여세 과세의 한계를 벗어난 것으로서 위법"

이 판결이 스스로 세운 법리로 증명함: complete_limit, gift_not_reorg
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "법 제2조 제3항, 제42조 제1항 제3호를 적용하여 증여세를 부과" -/
  f1 : w.basis = some .reorg
  /-- [s33] 원문: "원고의 조부인 소외 2는 2006. 2. 28. 소외 3 회사에 이 사건 부동산을 증여" -/
  f2 : w.assetGiftToCorp = true
  /-- [s33] 원문: "익금에 산입하여 2006 사업연도 법인세 1,567,990,230원을 신고·납부" -/
  f3 : w.corpTaxPaid = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "결손금이 없거나 결손금이 있더라도 그 한도 내에서 원고가 얻은 이익이 시행령 제31조 제6항 제1호에서 정한 과세대상에 해당하지 않는" -/
  a1 : w.outsideSpecificCorp

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w ∧ ¬ GeneralClauseOk w := by
  refine ⟨fun h => ?_, fun h => h.1 ⟨hf.f2, hf.f3, ha.a1⟩⟩
  have := h.reorgForm hf.f1
  rw [hf.f2] at this
  exact Bool.noConfusion this

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .reorg
    assetGiftToCorp := true
    corpTaxPaid := true
    outsideSpecificCorp := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2013Du15224
