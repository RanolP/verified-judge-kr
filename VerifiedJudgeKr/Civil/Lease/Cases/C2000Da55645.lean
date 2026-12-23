import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2001-01-19 선고 2000다55645 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2001-01-19_2000다55645.md` (sha256 `69551204e8cb495a…`).
문장 대장: `docs/lease3/ledger/2000다55645.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2000Da55645

namespace I1

/-!
## 쟁점 2000다55645-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s11] 원문: "원고의 임대차는 주택임대차보호법 제3조 제1항 소정의 대항요건을 갖추지 못하였다고 할 것이다"

**미증명** (rule_gap): 법원은 실제로 거주하지 않는 간접점유자인 임차인 자신의 주민등록은 대항요건이 되지 못하고 직접점유자(동생 소외 2)가 주민등록을 마쳐야 하는데 소외 2가 주민등록을 옮기지 않았다는 이유로 대항요건을 부정했다(s9~s11). 이 간접점유 법리는 규칙에 없다. 규칙의 문언 요건(RequisitesBy)은 임차인 본인의 전입신고일(f3)과 인도일(f5)만 보므로, 옮긴 사실에 규칙을 그대로 적용하면 오히려 Perfected w가 나와 법원의 판단과 어긋난다. 또 상대방인 피고의 권리 종류와 취득일(1998년 6월경 입주라고만 함)이 판결문에 없어 rival·rivalDate도 옮기지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 1997. 10. 20. 소외 1과 사이에 그 판시의 근린생활시설 및 다가구주택(이하 '이 사건 건물'이라고 한다)의 1층 및 4층에 관하여 임차보증금을 금 130,000,000원, 기간을 1997. 11. 20.부터 12개월로 각 정하여 임대차계약을 체결한 후" -/
  f1 : w.leased = true
  /-- [s8] 원문: "임차보증금을 금 130,000,000원" -/
  f2 : w.deposit = some 130000000
  /-- [s8] 원문: "1997. 10. 22. 이 사건 건물 소재지로 주민등록 전입신고를 마치고" -/
  f3 : w.registered = some 19971022
  /-- [s8] 원문: "1997. 10. 22. 이 사건 건물 소재지로 주민등록 전입신고를 마치고, 그 임대차계약서에 대하여 같은 달 23. 자로 확정일자를 받은 사실" -/
  f4 : w.fixedDate = some 19971023
  /-- [s8] 원문: "원고는 1998. 4. 15. 소외 1로부터 이 사건 건물의 2층 202호(이하 '이 사건 임차 부분'이라고 한다)를 인도받아" -/
  f5 : w.delivered = some 19980415

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 130000000
    registered := some 19971022
    fixedDate := some 19971023
    delivered := some 19980415 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2000Da55645
