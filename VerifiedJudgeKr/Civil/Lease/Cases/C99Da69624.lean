import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2000-04-21 선고 99다69624 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2000-04-21_99다69624.md` (sha256 `031fb9ae415e1fa5…`).
문장 대장: `docs/lease3/ledger/99다69624.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C99Da69624

namespace I1

/-!
## 쟁점 99다69624-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "채증법칙을 위반하였거나 심리를 다하지 아니하여 판결 결과에 영향을 미친 위법을 저질렀다고 하지 않을 수 없다"

**미증명** (court_undetermined): 대법원은 임대차계약이 통정허위표시이거나 피고가 실제로 입주하지 않은 가장임차인이라고 볼 여지가 충분하다고 하면서, 원심의 사실인정(실제 임대차계약 체결, 입주·인도)에 채증법칙 위반·심리미진이 있다고 하여 파기환송했다. 피고에게 우선변제권이 있는지 없는지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고가 1996. 4. 1. 이 사건 아파트를 주소지로 전입신고를 마친 사실은 알아 볼 수 있으나" -/
  f1 : w.registered = some 19960401
  /-- [s10] 원문: "그 임대차계약서에 1996. 4. 1. 자로 확정일자를 부여받았으며" -/
  f2 : w.fixedDate = some 19960401
  /-- [s8] 원문: "1996. 4. 3. 채권최고액 금 1억 3,000만 원, 채무자 소외 1, 근저당권자 원고로 된 근저당권설정등기" -/
  f3 : w.rival = .secured
  /-- [s8] 원문: "1996. 4. 3. 채권최고액 금 1억 3,000만 원, 채무자 소외 1, 근저당권자 원고로 된 근저당권설정등기" -/
  f4 : w.rivalDate = some 19960403
  /-- [s10] 원문: "이 사건 아파트를 주소지로 전입신고를 마친 사실" -/
  f5 : w.premises = .dwelling

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    registered := some 19960401
    fixedDate := some 19960401
    rival := .secured
    rivalDate := some 19960403 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C99Da69624
