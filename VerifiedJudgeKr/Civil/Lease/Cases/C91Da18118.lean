import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1991-08-13 선고 91다18118 (건물명도)

원문: precedent-kr `민사/대법원/대법원_1991-08-13_91다18118.md` (sha256 `7773b068ce7c2393…`).
문장 대장: `docs/lease3/ledger/91다18118.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C91Da18118

namespace I1

/-!
## 쟁점 91다18118-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s11] 원문: "원심이 같은 견해에서 이 사건 임대차의 대항력을 인정하였음은 옳고"

**미증명** (no_facts): OppRequisites w에는 상대방의 종류와 권리 취득일(경매라면 소멸하는 최선순위 권리의 등기일), 인도일, 주민등록(전입신고)일이 필요한데 판결문에는 날짜가 하나도 없고 원고가 어떤 지위에서 명도를 구하는지도 적혀 있지 않다. 목적물도 '이 사건 건물일부'라고만 적혀 주택인지 말하는 사실 구절이 없다. 약한 목표 Perfected w도 인도일·전입신고일이 없어 증명할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고가 이 사건 건물일부를 임차 입주하여" -/
  f1 : w.leased = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C91Da18118
