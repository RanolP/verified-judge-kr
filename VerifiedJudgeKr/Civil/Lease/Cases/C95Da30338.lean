import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1996-01-26 선고 95다30338 (배당이의)

원문: precedent-kr `민사/대법원/대법원_1996-01-26_95다30338.md` (sha256 `aef37592a672cec1…`).
문장 대장: `docs/lease3/ledger/95다30338.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C95Da30338

namespace I1

/-!
## 쟁점 95다30338-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "만일 이와 같은 사실이 인정된다면 위에서 본 바와 같이 피고가 주택임대차보호법 제3조 소정의 대항력을 갖추지 아니하였다고 단정할 수는 없다고 보여짐에도 불구하고"

**미증명** (court_undetermined): 대법원은 피고와 아들이 1992. 2. 17., 어머니가 1992. 3. 16. 주민등록 신고를 마치고 가족의 주민등록은 그대로였다는 사실을 '엿볼 수 있다'고만 하고, 그런 사실이 인정된다면 대항력을 갖추지 않았다고 단정할 수 없다며 심리미진·법리오해로 파기환송했다(s9). 경매신청 등기 전에 대항요건을 갖췄는지, 소액임차인의 우선변제권이 있는지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고는 1992. 2. 17. 소외 1로부터 이 사건 임차주택의 1층 중 방 1칸을 임차하여" -/
  f1 : w.leased = true
  /-- [s7] 원문: "이 사건 임차주택의 1층 중 방 1칸을 임차하여" -/
  f2 : w.premises = .dwelling
  /-- [s7] 원문: "이 사건 임차주택 등에 대한 근저당권자인 원고" -/
  f3 : w.rival = .secured
  /-- [s7] 원문: "서울민사지방법원은 1993. 1. 8. 임의경매 개시결정을 하였고, 같은 달 12. 그 기입등기가 이루어진 사실" -/
  f4 : w.auctionReg = some 19930112

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    auctionReg := some 19930112 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C95Da30338
