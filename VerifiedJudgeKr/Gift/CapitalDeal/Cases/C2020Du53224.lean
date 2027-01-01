import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2024-04-12 선고 2020두53224 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2024-04-12_2020두53224.md` (sha256 `920aed2c233f7741…`).
문장 대장: `docs/gift38/ledger/2020두53224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2020Du53224

namespace I1

/-!
## 쟁점 2020두53224-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s30] 원문: "이 사건 이익에 대하여 구 상증세법 제4조 제1항 제6호를 근거로 증여세를 과세할 수 없다"

이 판결이 스스로 세운 법리로 증명함: complete_limit, limit_cb_da, limit_item6
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "제4조 제1항 제6호, 제4호 및 제40조 제1항 제2호 (다)목에 따라" -/
  f1 : w.basis = some .general
  /-- [s14] 원문: "제40조 제1항 제2호 (다)목에 따라" -/
  f2 : w.cbItemDa = true
  /-- [s13] 원문: "2016. 9. 6." -/
  f3 : w.giftDate = some 20160906

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "발행 법인 최대주주의 특수관계인이 아닌 자가 전환사채를 인수한 거래" -/
  a1 : ¬ w.majorHolderRelated

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  intro h
  exact (h.generalLimit hf.f1).2.2.1 ⟨hf.f2, ⟨_, hf.f3, by decide⟩, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .general
    cbItemDa := true
    giftDate := some 20160906
    majorHolderRelated := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2020Du53224
