import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 2016-08-24 선고 2014다80839 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2016-08-24_2014다80839.md` (sha256 `b76a8796a3c8776a…`).
문장 대장: `docs/sale573/ledger/2014다80839.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C2014Da80839

namespace I1

/-!
## 쟁점 2014다80839-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s26] 원문: "원심으로서는 이 사건 매매에 상법 제69조가 우선 적용됨을 전제로 이 사건 당근에 즉시 발견할 수 없는 하자가 존재하는지, 존재한다면 원고가 적기에 그 통지를 발송하였는지 등과 함께"

**미증명** (court_undetermined): 상법 제69조가 우선 적용된다는 것까지만 정하고, 즉시 발견할 수 없는 하자인지와 적기에 통지했는지는 심리하도록 파기환송했다. 제69조의 적용 대상이라는 것만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "매매 목적물인 당근에 하자가 있다면 직접 담보책임을 부담하며" -/
  f1 : w.basis = some .saleDefect ∨ w.basis = some .kindDefect
  /-- [s11] 원문: "피고는 출하자로부터 위탁받은 당근을 2013. 1. 25. 구리농수산물도매시장에 상장하여 경매에 붙였고, 원고는 같은 날 상자당 84,000원씩 317상자 합계 26,628,000원 상당의 당근을 낙찰받았다" -/
  f2 : w.contracted = onDay 20130125
  /-- [s14] 원문: "2013. 5. 31. 피고에게 그로 인한 손해배상 등을 구하는 내용증명을 발송하였다" -/
  f3 : w.demanded.by_ = some 20130531

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원·피고 모두 상법상 상인에 해당하므로" -/
  a1 : w.sellerMerchant
  /-- [s16] 원문: "원·피고 모두 상법상 상인에 해당하므로" -/
  a2 : w.buyerMerchant

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : MerchantSale w := by
  refine ⟨Or.inl ha.a1, Or.inl ha.a2, ?_, 20130125, Or.inl ?_, by decide⟩
  · exact hf.f1.elim Or.inl (fun h => Or.inr (Or.inl h))
  · simp [hf.f2, onDay]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .kindDefect
    contracted := onDay 20130125
    demanded := ⟨none, some 20130531⟩
    sellerMerchant := True
    buyerMerchant := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C2014Da80839
