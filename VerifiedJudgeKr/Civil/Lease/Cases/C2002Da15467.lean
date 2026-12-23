import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2002-06-14 선고 2002다15467 (건물명도)

원문: precedent-kr `민사/대법원/대법원_2002-06-14_2002다15467.md` (sha256 `315c106bcadc9a4d…`).
문장 대장: `docs/lease3/ledger/2002다15467.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2002Da15467

namespace I1

/-!
## 쟁점 2002다15467-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "이 사건 ○○층을 주소지로 한 주민등록자가 있는지 여부를 심리하여 피고의 위 주민등록에 피고 주장의 임대차 공시의 효력이 있는지 여부를 가려 보았어야 함에도 불구하고"

**미증명** (court_undetermined): 대법원은 최초 주민등록(‘별층’)이 등기부상 표시와 다르다는 점만으로 공시 효력을 부정한 원심을 파기하면서, 별층으로 인식될 옥상층 등이 있는지와 그 층을 주소지로 한 다른 주민등록자가 있는지를 심리하라고 환송했다. 공시 효력이 있다는 판단(s13)은 ‘…없는 한’이라는 조건부여서 대항력의 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 다세대 주택 중 피고가 점유·사용하고 있던 ○○층△△호 부분" -/
  f1 : w.premises = .dwelling
  /-- [s8] 원문: "부동산강제경매절차에서 이 사건 다세대 주택 중 피고가 점유·사용하고 있던 ○○층△△호 부분(이하 ‘이 사건 구분소유 부분’이라고 한다)을 낙찰받아" -/
  f2 : w.rival = .auctionBuyer
  /-- [s8] 원문: "낙찰받아 2000. 2. 25. 낙찰대금을 완납한 사실" -/
  f3 : w.rivalDate = some 20000225
  /-- [s8] 원문: "피고가 1992. 2. 24. 이 사건 구분소유 부분에 대하여 ‘인천 강화군 (주소 생략), 101 □□빌라◇-별층’으로 전입신고를 하여 위 주소로 주민등록이 된 사실" -/
  f4 : w.registered = some 19920224

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    registered := some 19920224
    rival := .auctionBuyer
    rivalDate := some 20000225 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2002Da15467
