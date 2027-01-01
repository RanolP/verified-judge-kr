import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대구고등법원 1989-06-01 선고 88나4073 (손해배상(기))

원문: precedent-kr `민사/하급심/대구고등법원_1989-06-01_88나4073.md` (sha256 `4408ebc4b8a7ec20…`).
문장 대장: `docs/sale573/ledger/88나4073.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C88Na4073

namespace I1

/-!
## 쟁점 88나4073-1 — 보정용

법원의 결론: 담보책임을 물을 권리가 기간의 도과나 검사·통지의 해태로 막힌다
[s18] 원문: "검사 및 하자통지의무를 게을리 한 원고로서는 피고에게 그 하자로 인한 손해배상을 청구할 수 없다고 할 것이니"

**미증명** (other): 순환. 지체 없는 검사와 즉시 통지가 없었다는 것(promptNotice의 부정)은 다툰 점에 대한 법원의 평가다. 받지 않으면 상인 사이의 매매이고 바로 발견할 수 있는 하자라는 데까지만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "피고에게 그 하자로 인한 손해배상을 청구할 수 없다" -/
  f1 : w.basis = some .saleDefect ∨ w.basis = some .kindDefect
  /-- [s12] 원문: "같은 해 5.28. 원고에게 아이소부타놀 5,090킬로그램을 보낸 사실" -/
  f2 : w.delivered = onDay 19870528
  /-- [s17] 원문: "화공약품상인 피고 모두 위 거래당시 도대체 부타놀에 앞에서 본 바와 같이 여러종류가 있다는 사실을 알지 못한 것으로 보인다" -/
  f4 : w.sellerKnew = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원·피고 사이의 위 부타놀거래는 상인간의 매매에 해당한다 할 것으로" -/
  a1 : w.sellerMerchant
  /-- [s14] 원문: "원·피고 사이의 위 부타놀거래는 상인간의 매매에 해당한다 할 것으로" -/
  a2 : w.buyerMerchant
  /-- [s15] 원문: "피고로부터 위 부타놀을 수령한 후 지체없이 이를 검사하였더라면 그것이 원고가 애초에 주문한 노말부타놀이 아님을 쉽게 발견할 수 있고" -/
  a4 : w.hidden = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : MerchantSale w ∧ w.hidden = some false := by
  exact ⟨⟨Or.inl ha.a1, Or.inl ha.a2, hf.f1.elim Or.inl (fun h => Or.inr (Or.inl h)), 19870528, Or.inr (by simp [hf.f2, onDay]), by decide⟩, ha.a4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .kindDefect
    delivered := onDay 19870528
    hidden := some false
    sellerKnew := some false
    sellerMerchant := True
    buyerMerchant := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C88Na4073
