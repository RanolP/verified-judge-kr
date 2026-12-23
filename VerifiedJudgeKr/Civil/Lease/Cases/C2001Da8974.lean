import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2001-04-27 선고 2001다8974 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2001-04-27_2001다8974.md` (sha256 `0cf4cc210387f54a…`).
문장 대장: `docs/lease3/ledger/2001다8974.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2001Da8974

namespace I1

/-!
## 쟁점 2001다8974-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "소외 1에게 이 사건 임차권에 관한 처분 권한이 없었다고 본 원심판결에는 채증법칙 위반 등으로 인하여 사실을 오인하였거나, 대리권에 관한 법리를 오해한 위법이 있고"

**미증명** (court_undetermined): 대법원은 원고의 처(소외 1)가 권한 없이 임차권을 처분했다고 본 원심의 사실인정을 채증법칙 위반으로 파기하고 환송했다. 임대차관계가 소멸했는지, 원고가 대항력 있는 임차인의 지위를 유지하는지를 스스로 정하지 않았고(s14: '가사 원고가 대항력을 갖춘 임차인의 지위를 유지하고 있다고 하여도'), 소액임차인의 우선변제권 유무에 관한 결론을 내지 않았다. 두 번째 파기 사유(우선변제 한도인 주택가액의 2분의 1)는 금액 문제로 이 영역 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "원고는 1993. 10. 10. 위 근화주택으로부터 이 사건 주택을 보증금 3,000만 원에 임차하여" -/
  f1 : w.leased = true
  /-- [s6] 원문: "원고는 1993. 10. 10. 위 근화주택으로부터 이 사건 주택을 보증금 3,000만 원에 임차하여" -/
  f2 : w.premises = .dwelling
  /-- [s6] 원문: "1994. 4. 20.까지 전입신고를 마친 사실" -/
  f3 : ∃ y : Nat, w.registered = some y ∧ y ≤ 19940420
  /-- [s6] 원문: "1순위 근저당권자인 피고에게 모두 배당하는 내용의 배당표를 작성한 사실" -/
  f4 : w.rival = .secured

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    registered := some 19940420
    rival := .secured }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, ⟨19940420, rfl, Nat.le_refl _⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2001Da8974
