import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2011-11-10 선고 2011다54686 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2011-11-10_2011다54686.md` (sha256 `c648ea66a63449e4…`).
문장 대장: `docs/tort766/ledger/2011다54686.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2011Da54686

namespace I2

/-!
## 쟁점 2011다54686-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s22] 원문: "원심의 위와 같은 판단은 정당하고, 거기에 소멸시효 중단사유에 관한 법리오해 등의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: counter_prosecution, payment_order_claim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고의 2000. 2. 21. 자 강간으로 인한 손해배상청구권" -/
  f1 : w.basis = .tort
  /-- [s13] 원문: "검사는 피고에 대하여 혐의 없음의 처분을 하고" -/
  f2 : w.debtor = .privateParty
  /-- [s13] 원문: "원고를 무고 및 간통 혐의로 기소하였으며" -/
  f3 : w.creditor = .privateParty
  /-- [s21] 원문: "이 사건 손해배상금의 지급을 구하는 지급명령을 신청하였으나" -/
  f4 : w.claimKind = some .paymentOrder
  /-- [s21] 원문: "원고가 2007. 9. 21. 서울서부지방법원 2007차13455호로 이 사건 손해배상금의 지급을 구하는 지급명령을 신청하였으나" -/
  f5 : w.claimDate = some 20070921
  /-- [s21] 원문: "지급명령신청서가 2007. 11. 13. 각하되었으나" -/
  f6 : w.dismissedOn = some 20071113
  /-- [s21] 원문: "2008. 3. 18. 이 사건 소를 제기하였으므로" -/
  f7 : w.refiledDate = some 20080318
  /-- [s13] 원문: "원고가 피고를 2000. 2. 21. 자 강간 등의 혐의로 고소하였으나 검사는 피고에 대하여 혐의 없음의 처분을 하고, 오히려 2001. 3. 6. 원고를 무고 및 간통 혐의로 기소하였으며, 원고는 2001. 8. 9. 제1심법원에서 전부 유죄의 판결을 선고받았다가, 2002. 10. 10. 항소심법원에서 2000. 2. 21. 자 간통의 점과 이에 기한 무고의 점에 대하여 무죄판결을 받았고, 그 판결은 2004. 9. 24. 대법원의 상고기각판결로 확정된 사실" -/
  f8 : w.counterAcquittedOn = some 20040924
  /-- [s13] 원문: "원고의 2000. 2. 21. 자 강간으로 인한 손해배상청구권" -/
  f9 : w.actDate = some 20000221

theorem holding (w : World) (hf : Findings w) : RefiledInterrupted w := by
  have hp := longYears_of_private w hf.f2 hf.f3
  refine ⟨⟨_, hf.f4, Or.inr rfl⟩, 20070921, 20071113, 20080318, hf.f5, hf.f6, hf.f7, .running _ ?_ ?_, by decide, by decide, by decide⟩
  · exact not_done_of_unknown (n := 20040924) (fun e he => .counterProsecuted _ hf.f8 he) (by decide)
  · exact not_longDone_of_unrealized (n := 20000221) (fun e he => .beforeAct _ hf.f9 he) (by rw [hp]; decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimKind := some .paymentOrder
    claimDate := some 20070921
    dismissedOn := some 20071113
    refiledDate := some 20080318
    counterAcquittedOn := some 20040924
    actDate := some 20000221 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2011Da54686
