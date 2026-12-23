import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2001-05-15 선고 2001다18513 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2001-05-15_2001다18513.md` (sha256 `aefb9f55eb09887c…`).
문장 대장: `docs/lease3/ledger/2001다18513.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2001Da18513

namespace I1

/-!
## 쟁점 2001다18513-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "원심판결에는 원고의 위에서 본 주장에 대한 판단을 제대로 하지 아니한 판단유탈의 잘못이 있다 할 것이다"

**미증명** (court_undetermined): 대법원은 피고가 우선변제를 받을 임차인의 범위에 드는지 결론을 내지 않았다. 피고 본인의 보증금이 1,300만 원이라는 원심의 인정은 수긍했으나, 딸(소외 2)의 보증금 800만 원을 가정공동생활자로 합산해야 하는지(시행령 제3조 제4항)를 원심이 판단하지 않았다는 이유로 파기환송했다. 가정공동생활 합산은 이 영역의 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고의 이 사건 아파트에 관한 임대차보증금은 2,100만 원이 아니라 1,300만 원임이 인정된다는 원심의 사실인정은 수긍할 수 있고" -/
  f1 : w.leased = true
  /-- [s8] 원문: "이 사건 아파트에 관한 임대차보증금" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "피고의 이 사건 아파트에 관한 임대차보증금은 2,100만 원이 아니라 1,300만 원임이 인정된다는 원심의 사실인정은 수긍할 수 있고" -/
  f3 : w.deposit = some 13000000
  /-- [s7] 원문: "원고가 소외 1 소유의 이 사건 아파트에 대한 1998. 2. 14. 자 채권최고액 4천만 원의 근저당권부채권 3,300만 원에 기하여 신청한 이 사건 경매" -/
  f4 : w.rival = .secured
  /-- [s7] 원문: "1998. 2. 14. 자 채권최고액 4천만 원의 근저당권부채권" -/
  f5 : w.rivalDate = some 19980214

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 13000000
    rival := .secured
    rivalDate := some 19980214 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2001Da18513
