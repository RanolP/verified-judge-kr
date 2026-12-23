import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2025-04-15 선고 2024다326398 (임대차보증금반환[주택 임차인의 점유 상실 후 마쳐진 임차권등기의 대항력이 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2025-04-15_2024다326398.md` (sha256 `6441f71eaa3059a6…`).
문장 대장: `docs/lease3/ledger/2024다326398.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2024Da326398

namespace I1

/-!
## 쟁점 2024다326398-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s37] 원문: "원심은 여러 사정에 비추어 소외 1이 이 사건 주택에 대한 점유를 상실한 시점이 언제인지를 심리한 후 위 법리에 따라 소외 1이 피고에게 위 임차권의 효력을 주장할 수 있는지를 판단하였어야 한다"

**미증명** (court_undetermined): 대법원은 임차인이 임차권등기(2019. 4. 8.) 전에 점유를 상실하였다면 대항력이 그때 소멸하고 경매 매수인에게 대항할 수 없다는 법리만 밝히고, 점유를 상실한 시점이 언제인지 심리하라며 파기환송했다(s34 ‘상실하였다면’, s37). 점유 상실일은 인정사실로 확정되지 않았다(s16은 ‘그 후 이사하였다’고만 적고, 2019. 4. 5. 퇴거는 원심의 인정으로 s24에 소개될 뿐이다). 임차권등기에 따른 새 대항력(법 제3조의3 제5항)도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외 1은 2017. 2. 8. 소외 2로부터 이 사건 주택을 보증금 95,000,000원, 기간 2017. 2. 27.부터 2019. 2. 26.까지로 정하여 임차한 후" -/
  f1 : w.leased = true
  /-- [s9] 원문: "이 사건 주택을 보증금 95,000,000원" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "보증금 95,000,000원" -/
  f3 : w.deposit = some 95000000
  /-- [s9] 원문: "2017. 2. 27. 이 사건 주택을 인도받고 주민등록을 마쳤고" -/
  f4 : w.delivered = some 20170227
  /-- [s9] 원문: "2017. 2. 27. 이 사건 주택을 인도받고 주민등록을 마쳤고" -/
  f5 : w.registered = some 20170227
  /-- [s9] 원문: "2017. 3. 20. 이 사건 임대차계약서에 확정일자를 부여받았다" -/
  f6 : w.fixedDate = some 20170320
  /-- [s20] 원문: "이 사건 강제경매 절차에서, 피고는 이 사건 주택을 매수하여" -/
  f7 : w.rival = .auctionBuyer
  /-- [s19] 원문: "2019. 9. 18. 강제경매 개시 결정이 내려져 같은 날 그 등기가 마쳐졌다" -/
  f8 : w.auctionReg = some 20190918

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 95000000
    delivered := some 20170227
    registered := some 20170227
    fixedDate := some 20170320
    rival := .auctionBuyer
    auctionReg := some 20190918 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2024Da326398
