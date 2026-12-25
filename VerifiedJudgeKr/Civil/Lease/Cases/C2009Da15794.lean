import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2009-05-28 선고 2009다15794 (유류분반환청구)

원문: precedent-kr `민사/대법원/대법원_2009-05-28_2009다15794.md` (sha256 `7d89b8c535440fcd…`).
문장 대장: `docs/lease3/ledger/2009다15794.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2009Da15794

namespace I1

/-!
## 쟁점 2009다15794-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s26] 원문: "증여로 인하여 이 사건 부동산의 소유권이 피고에게 양도됨으로써 피고는 임대인의 지위를 승계하였다 할 것이고"

**미증명** (no_facts): OppRequisites에는 양수인의 소유권 취득일(2006. 5. 9.) 전에 인도와 주민등록을 마쳤다는 사실이 필요한데, 판결문에는 임차인들의 인도일·주민등록일을 말하는 구절이 없다. 법원은 '증여 당시 위 각 임차인들은 제3자에 대한 대항력을 갖추고 있었던 것으로 보이는바'라고만 했고, 이는 결론 자체여서 전제로 받지 않았다. 법 적용 대상인 임대차라는 것과 기준일만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "각 임대함으로써" -/
  f1 : w.leased = true
  /-- [s23] 원문: "이 사건 부동산은 다세대주택으로서" -/
  f2 : w.premises = .dwelling
  /-- [s26] 원문: "피고에게 이 사건 부동산을 증여하였음을 알 수 있고" -/
  f3 : w.rival = .transferee
  /-- [s16] 원문: "2006. 5. 9. 피고 명의로 소유권이전등기를 마쳐 준 사실" -/
  f4 : w.rivalDate = some 20060509

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LeaseCovered w ∧ refDate w = some 20060509 := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, by simp [refDate, hf.f3, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .transferee
    rivalDate := some 20060509 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2009Da15794
