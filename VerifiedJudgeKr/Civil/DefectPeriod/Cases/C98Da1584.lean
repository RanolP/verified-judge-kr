import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1999-01-29 선고 98다1584 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1999-01-29_98다1584.md` (sha256 `34a3103fd1227c31…`).
문장 대장: `docs/sale573/ledger/98다1584.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C98Da1584

namespace I1

/-!
## 쟁점 98다1584-1 — 보정용

법원의 결론: 담보책임을 물을 권리가 기간의 도과나 검사·통지의 해태로 막힌다
[s15] 원문: "원고는 상법 제69조 제1항이 정한 6월의 기간이 경과됨으로써 이 사건 손해배상청구권을 행사할 수 없다고 판단한 조치는 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 매매계약일과 수령일이 판결문에 없어 상법 제69조가 적용되는 매매(MerchantSale: 1963. 1. 1. 이후)라는 것을 끌어낼 수 없다. 또 원고가 상인인지는 상고이유 제1점에서 다툰 점이라, 그 결론(a2)을 전제로 받으면 그 부분은 순환이다. 6월 안에 발견·통지하지 않아 통지 요건을 갖추지 못했다는 것만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "상사매매에 있어서 매도인의 하자담보책임" -/
  f1 : w.basis = some .saleDefect
  /-- [s15] 원문: "원고가 피고로부터 이 사건 건물에 대한 점유를 이전받은 날부터 6월 내에 피고에게 이 사건 건물에 대한 하자를 발견하여 즉시 통지하지 아니한 사실을 자인하고 있어" -/
  f2 : w.noticedIn6 = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "당시 부동산임대업을 하고 있던 상인인 피고" -/
  a1 : w.sellerMerchant
  /-- [s11] 원문: "원고는 위 개업준비행위에 착수하였을 때 상인자격을 취득하였다 할 것이다" -/
  a2 : w.buyerMerchant

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : NoticeFailed w := by
  exact Or.inr (Or.inl hf.f2)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect
    noticedIn6 := some false
    sellerMerchant := True
    buyerMerchant := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C98Da1584
