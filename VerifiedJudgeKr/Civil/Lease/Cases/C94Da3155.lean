import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1994-06-24 선고 94다3155 (전세보증금)

원문: precedent-kr `민사/대법원/대법원_1994-06-24_94다3155.md` (sha256 `a2c34908688b0e1f…`).
문장 대장: `docs/lease3/ledger/94다3155.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C94Da3155

namespace I1

/-!
## 쟁점 94다3155-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s10] 원문: "원고는 제3자에 대하여 대항력을 취득하였다고 보아야 할 것"

**미증명** (rule_gap): 법원은 임대인의 승낙을 받은 전차인(소외 2)이 주택을 인도받고 자기 주민등록을 마친 때부터 임차인(원고)이 대항력을 취득한다고 했다(s8, s10). 규칙의 인도(delivered)·주민등록(registered)은 임차인 본인과 그 가족의 것만 담고, 전대와 간접점유(전차인의 인도·주민등록으로 임차인이 대항요건을 갖추는 법리)는 규칙에 없다. 원고 자신은 입주하거나 주민등록을 마친 바 없다(s7). 또 전차인의 주민등록 이전일은 '1990.10.26.경'으로만 적혀 있고 인도일은 따로 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고는 1990.10.1. 소외 1로부터 그의 소유인 이 사건 주택을 임차보증금 15,000,000원, 임차기간은 1990.10.15.부터 1년간으로 정하여 임차하기로 하는 임대차계약을 체결한 사실" -/
  f1 : w.leased = true
  /-- [s7] 원문: "그의 소유인 이 사건 주택을 임차보증금 15,000,000원" -/
  f2 : w.premises = .dwelling
  /-- [s7] 원문: "소외 1로부터 그의 소유인 이 사건 주택을" -/
  f3 : w.lessor = .owner
  /-- [s7] 원문: "임차보증금 15,000,000원" -/
  f4 : w.deposit = some 15000000
  /-- [s7] 원문: "피고는 1991.6.25.경 위 소외 1로부터 이 사건 주택을 매수하고 같은 해 7.29. 그의 명의로 소유권이전등기를 경료한 사실" -/
  f5 : w.rival = .transferee
  /-- [s7] 원문: "피고는 1991.6.25.경 위 소외 1로부터 이 사건 주택을 매수하고 같은 해 7.29. 그의 명의로 소유권이전등기를 경료한 사실" -/
  f6 : w.rivalDate = some 19910729

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ w.rival = .transferee := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 15000000
    rivalDate := some 19910729 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C94Da3155
