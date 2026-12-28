import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대구고등법원 1987-02-05 선고 86나926 (물품대금청구사건)

원문: precedent-kr `민사/하급심/대구고등법원_1987-02-05_86나926.md` (sha256 `db2cd6843e641305…`).
문장 대장: `docs/sale573/ledger/86나926.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C86Na926

namespace I1

/-!
## 쟁점 86나926-1 — 보정용

법원의 결론: 담보책임을 물을 권리가 기간의 도과나 검사·통지의 해태로 막힌다
[s10] 원문: "비료포대를 납품받는 즉시 검사하여 그 하자를 통보하지 아니한 피고로서는 위 하자를 이유로 원·피고간의 위 매매계약을 해제할 수 없다 할 것이니"

**미증명** (no_facts): 하자가 즉시 발견할 수 있는 것인지 숨은 것인지 말하는 구절이 없고, 6월 안에 통지가 없었다거나 발견한 즉시 통지하지 않았다는 인정도 없어 통지 요건의 불비(NoticeFailed)를 끌어낼 수 없다. 납품과 통지의 해가 s9(1984년)와 s10(1985년·1986년)에서 서로 달라 통지까지의 기간도 셀 수 없다. 제69조의 적용 대상인 매매이고 즉시 검사·통지하지 않았다는 것만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 하자를 이유로 원·피고간의 위 매매계약을 해제할 수 없다" -/
  f1 : w.basis = some .saleDefect ∨ w.basis = some .kindDefect
  /-- [s9] 원문: "원고는 1984.12.1. 피고와 사이에 원고가 생산하는 25킬로그람들이 비료포대 400,000매를 대금 58,960,000원에 피고에게 납품하는 매매계약을 체결한 다음" -/
  f2 : w.contracted = onDay 19841201
  /-- [s9] 원문: "같은 해 12.16.부터 같은 해 12.31.까지 사이에 위 비료포대를 모두 납품하고" -/
  f3 : w.delivered = ⟨some 19841216, some 19841231⟩

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고는 합성수지의 가공 및 판매업을" -/
  a1 : w.sellerMerchant
  /-- [s9] 원문: "피고는 비료생산 및 판매업을 각 경영하는 회사인데" -/
  a2 : w.buyerMerchant
  /-- [s10] 원문: "비료포대를 납품받는 즉시 검사하여 그 하자를 통보하지 아니한 피고" -/
  a3 : ¬ w.promptNotice

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : MerchantSale w ∧ ¬ w.promptNotice := by
  refine ⟨⟨ha.a1, ha.a2, ?_, 19841201, Or.inl ?_, by decide⟩, ha.a3⟩
  · exact hf.f1.elim Or.inl (fun h => Or.inr (Or.inl h))
  · simp [hf.f2, onDay]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .kindDefect
    contracted := onDay 19841201
    delivered := ⟨some 19841216, some 19841231⟩
    sellerMerchant := True
    buyerMerchant := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C86Na926
