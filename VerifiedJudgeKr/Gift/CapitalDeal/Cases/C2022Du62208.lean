import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2024-04-12 선고 2022두62208 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2024-04-12_2022두62208.md` (sha256 `ccc7950ecca6e452…`).
문장 대장: `docs/gift38/ledger/2022두62208.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2022Du62208

namespace I1

/-!
## 쟁점 2022두62208-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s35] 원문: "이 사건 이익에 대하여 구 상증세법 제4조 제1항 제6호를 근거로 증여세를 과세할 수 없다"

이 판결이 스스로 세운 법리로 증명함: complete_limit, limit_cb_na, limit_item6
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "제4조 제1항 제4호, 제6호에 따라 이 사건 조항을 준용하여" -/
  f1 : w.basis = some .general
  /-- [s17] 원문: "제40조 제1항 제2호 (나)목" -/
  f2 : w.cbItemNa = true
  /-- [s15] 원문: "2016. 3. 7." -/
  f3 : w.giftDate = some 20160307
  /-- [s11] 원문: "△△△은 2013. 8. 30. 이 사건 신주인수권부사채에서 분리한 권면액 100억 원의 신주인수권증권을 원고에게 5억 원, 권면액 50억 원의 신주인수권증권을 소외 1에게 2억 5,000만 원에 각 양도하는 계약" -/
  f4 : w.acquiredFromIssuer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "발행 법인이나 자본시장법 제9조 제12항에 따른 인수인으로부터 신주인수권증권을 취득한 것이 아닌" -/
  a1 : ¬ w.sellerUnderwriter

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  intro h
  exact (h.generalLimit hf.f1).2.2.2 ⟨hf.f2, ⟨_, hf.f3, by decide⟩, not_underwriterRoute_of hf.f4 ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .general
    cbItemNa := true
    giftDate := some 20160307
    acquiredFromIssuer := some false
    sellerUnderwriter := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2022Du62208
