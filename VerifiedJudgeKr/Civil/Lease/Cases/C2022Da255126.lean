import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2023-02-02 선고 2022다255126 (구상금[주택임대차보호법 제3조의2 제7항에서 정한 금융기관이 임차인으로부터 보증금반환채권을 양수한 후 그에 기해 경매절차에서 배당요구를 하여 보증금 일부를 배당받고, 경매절차에서 임차주택을 매수한 피고들을 상대로 전세보증금 잔액에 대해 양수금 또는 구상금 지급을 구한 사안])

원문: precedent-kr `민사/대법원/대법원_2023-02-02_2022다255126.md` (sha256 `d16d7b5b4fbb0705…`).
문장 대장: `docs/lease3/ledger/2022다255126.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2022Da255126

namespace I1

/-!
## 쟁점 2022다255126-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s14] 원문: "원심의 판단은 위 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 판결문에는 임차인 소외인이 주택을 인도받은 날, 주민등록을 마친 날, 상대방(피고들)이 어떤 지위에서 언제 권리를 취득했는지, 경매로 소멸하는 최선순위 권리의 등기일을 말하는 구절이 없다. 원심의 '대항력을 취득', '대항력이 여전히 유지'(s13)는 결론 자체여서 전제로 받지 않았다. 이 판결의 실제 쟁점(보증금반환채권을 양수한 금융기관이 배당요구를 하여 일부만 배당받은 경우 임차인의 대항력 유지: 법 제3조의2 제7항)은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "임차인 소외인이 이 사건 주택에 대한 대항력을 취득한 이후 이 사건 전세계약보증금 반환채권" -/
  f1 : w.leased = true
  /-- [s13] 원문: "임차인 소외인이 이 사건 주택에 대한 대항력을 취득한 이후" -/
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

end VJK.Civil.Lease.Cases.C2022Da255126
