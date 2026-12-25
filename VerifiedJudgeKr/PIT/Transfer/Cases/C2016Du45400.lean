import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2016-11-10 선고 2016두45400 (양도소득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-11-10_2016두45400.md` (sha256 `f5462684661a7d3f…`).
문장 대장: `docs/pit88/ledger/2016두45400.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2016Du45400

namespace I1

/-!
## 쟁점 2016두45400-1 — 검증용(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s11] 원문: "이를 전제로 한 이 사건 처분은 적법하다"

이 판결이 스스로 세운 법리로 증명함: burdened_gift
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2012. 5. 24." -/
  f1 : w.date = some 20120524
  /-- [s10] 원문: "이 사건 부동산" -/
  f2 : w.asset = some .realEstate
  /-- [s10] 원문: "이 사건 부담부증여계약을 체결" -/
  f3 : w.form = some .burdenedGift
  /-- [s10] 원문: "피담보채무(이하 ‘이 사건 채무’라고 한다)를 인수하기로 하는" -/
  f4 : w.debtAssumed = true
  /-- [s10] 원문: "이 사건 의료법인에 증여" -/
  f5 : w.recipient = some .corporation
  /-- [s10] 원문: "위 채무의 인수에 대하여 거절의 의사표시" -/
  f6 : w.creditorConsented = false

theorem holding (w : World) (hf : Findings w) : w.evidentNonPayment = false → TransferMet w := by
  intro h; simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, h, hf.f1, hf.f2, hf.f3, hf.f4, hf.f5, hf.f6]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 20120524
    asset := some .realEstate
    form := some .burdenedGift
    debtAssumed := true
    recipient := some .corporation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C2016Du45400
