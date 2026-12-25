import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2003-08-22 선고 2003다12717 (임대차보증금)

원문: precedent-kr `민사/대법원/대법원_2003-08-22_2003다12717.md` (sha256 `609e989ce6ce12c9…`).
문장 대장: `docs/lease3/ledger/2003다12717.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2003Da12717

namespace I1

/-!
## 쟁점 2003다12717-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s9] 원문: "원심이 피고의 원고에 대한 임대차보증금반환의무를 긍정한 결론은 정당하고"

**미증명** (no_facts): OppRequisites w에 필요한 인도일·주민등록일과 상대방(계약해제로 소유권을 회복한 피고)의 권리 취득일을 말하는 구절이 판결문에 없다. s8은 일반 법리로만 적혀 있고 이 사건의 날짜를 인정한 문장이 없다. 또 이 판결의 법리(계약해제 전에 대항요건을 갖춘 임차인은 민법 제548조 제1항 단서의 제3자)는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "주거용 단독주택 및 그 부지인 토지를 임차한 이 사건" -/
  f1 : w.leased = true
  /-- [s11] 원문: "주거용 단독주택 및 그 부지인 토지를 임차한 이 사건" -/
  f2 : w.premises = .dwelling

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Housing w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2003Da12717
