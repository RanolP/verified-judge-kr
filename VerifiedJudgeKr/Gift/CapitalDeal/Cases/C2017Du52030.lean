import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2019-04-11 선고 2017두52030 (증여세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-04-11_2017두52030.md` (sha256 `05051c02bbe5e365…`).
문장 대장: `docs/gift38/ledger/2017두52030.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2017Du52030

namespace I1

/-!
## 쟁점 2017두52030-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s23] 원문: "(나)목과 같은 항 제3호에 관한 법리를 오해하는 등의 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "구 상증세법 제40조 제1항 제2호 (나)목에 따라 증여세를 부과할 수 없다" -/
  f1 : w.basis = some .convertible
  /-- [s10] 원문: "구 상증세법 제40조 제1항 제2호 (나)목에 따라 증여세를 부과할 수 없다" -/
  f2 : w.cbItemNa = true
  /-- [s9] 원문: "십칠차유동화도 이 사건 사채의 발행 당일에 이 사건 신주인수권을 분리하여 원고에게 매도" -/
  f3 : w.acquiredFromIssuer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "50인 이상의 개인투자자를 상대로 매도의 청약을 하거나 매수의 청약을 권유할 목적으로 이 사건 사채 또는 이 사건 신주인수권을 취득하였다고 볼 수 없으므로" -/
  a1 : ¬ w.sellerUnderwriter

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ UnderwriterRoute w := by
  exact not_underwriterRoute_of hf.f3 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .convertible
    cbItemNa := true
    acquiredFromIssuer := some false
    sellerUnderwriter := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2017Du52030
