import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2012-05-09 선고 2010두22597 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-05-09_2010두22597.md` (sha256 `8d299921c52e3c60…`).
문장 대장: `docs/pit39/ledger/2010두22597.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2010Du22597

namespace I1

/-!
## 쟁점 2010두22597-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다
[s14] 원문: "이 사건 수용보상금의 공탁일인 2004. 12. 2.이 아니라 위 판결의 확정일인 2010. 5. 13.로 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: payeeDisputeDeposit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 토지를 수용하면서" -/
  f1 : w.item = Item.capital
  /-- [s12] 원문: "그 판결은 2010. 5. 13. 확정" -/
  f2 : w.litigationFinal = some 20100513
  /-- [s15] 원문: "신고불성실가산세와 납부불성실가산세를 부과한 이 사건 처분" -/
  f3 : w.disp = true
  /-- [s15] 원문: "2005. 5. 1.부터 5. 31.까지 이 사건 토지의 양도로 인한 양도소득과세표준 확정신고" -/
  f4 : w.year = some 2004
  /-- [s12] 원문: "이에 한국토지공사는 2004. 12. 2. 위 가처분결정이 있다는 이유로 이 사건 수용보상금을 공탁하고" -/
  f5 : w.payeeDispute = true

theorem holding (w : World) (hf : Findings w) : Struck w := by
  exact Or.inl ⟨hf.f3, Or.inl ⟨20100513, .capitalDeposit _ hf.f1 hf.f5 hf.f2, 2004, hf.f4, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.capital
    litigationFinal := some 20100513
    payeeDispute := true
    disp := true
    year := some 2004 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C2010Du22597
