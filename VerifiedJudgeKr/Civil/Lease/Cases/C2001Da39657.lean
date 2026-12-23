import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2001-10-30 선고 2001다39657 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2001-10-30_2001다39657.md` (sha256 `06b73e6162d17fd6…`).
문장 대장: `docs/lease3/ledger/2001다39657.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2001Da39657

namespace I1

/-!
## 쟁점 2001다39657-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "원심이 이 사건 피고의 임차건물이 소유권등기되고 경매신청의 목적물이 될 수 있는 것인지의 여부와 그에 따른 임차인의 우선변제권의 유무 등에 관하여 더욱 심리하지 아니한 채"

**미증명** (court_undetermined): 대법원은 피고에게 소액임차인의 우선변제권이 있는지 결론을 내지 않았다. 임차한 미등기건물이 소유권등기되어 경매신청의 등기가 될 수 있는지를 원심이 심리하지 않았다는 이유로 파기환송했다. 미등기 주택의 임차인이 대지의 환가대금에서 우선변제받는 문제(대지만의 경매)는 이 영역의 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "미등기건물에 관하여는 미등기인채로 인도받아 피고에게 임차보증금 3,000만 원에 임대하였고" -/
  f1 : w.leased = true
  /-- [s6] 원문: "지상의 연와조 평옥개 주택 1동 33.92㎡" -/
  f2 : w.premises = .dwelling
  /-- [s6] 원문: "피고에게 임차보증금 3,000만 원에 임대하였고" -/
  f3 : w.deposit = some 30000000
  /-- [s6] 원문: "근저당권자인 원고에 우선하여 12,000,000원을 배당하였다" -/
  f4 : w.rival = .secured

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 30000000
    rival := .secured }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2001Da39657
