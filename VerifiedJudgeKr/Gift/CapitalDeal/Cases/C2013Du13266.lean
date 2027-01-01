import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2015-10-15 선고 2013두13266 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-10-15_2013두13266.md` (sha256 `ba6a7321b0346d76…`).
문장 대장: `docs/gift38/ledger/2013두13266.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2013Du13266

namespace I1

/-!
## 쟁점 2013두13266-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s33] 원문: "이 사건 처분은 증여세 과세의 한계를 벗어난 것으로서 위법"

이 판결이 스스로 세운 법리로 증명함: complete_limit, gift_not_reorg, limit_corp_threshold
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "법 제2조 제3항, 제42조 제1항 제3호를 적용하여 증여세를 부과" -/
  f1 : w.basis = some .reorg
  /-- [s32] 원문: "원고의 외조부인 소외인은 2006. 2. 28. 호봉건업에 이 사건 부동산을 증여" -/
  f2 : w.assetGiftToCorp = true
  /-- [s32] 원문: "익금에 산입하여 2006 사업연도 법인세 1,567,990,230원을 신고·납부" -/
  f3 : w.corpTaxPaid = true
  /-- [s32] 원문: "2006 사업연도 종료일을 기준으로 결손금이 7,896,809원에 그치는" -/
  f4 : w.lossCap = some 7896809
  /-- [s32] 원문: "2006. 2. 28. 호봉건업에 이 사건 부동산을 증여" -/
  f5 : w.giftDate = some 20060228

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w ∧ (w.suspended ∨ ¬ GeneralClauseOk w) := by
  refine ⟨fun h => ?_, ?_⟩
  · have := h.reorgForm hf.f1
    rw [hf.f2] at this
    exact Bool.noConfusion this
  · by_cases hs : w.suspended
    · exact Or.inl hs
    · exact Or.inr fun h => h.1 ⟨hf.f2, hf.f3, hs, ⟨_, hf.f4, by decide⟩, _, hf.f5, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .reorg
    assetGiftToCorp := true
    corpTaxPaid := true
    lossCap := some 7896809
    giftDate := some 20060228 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2013Du13266
