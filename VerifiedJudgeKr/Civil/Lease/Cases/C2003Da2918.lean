import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2003-07-25 선고 2003다2918 (채무부존재확인)

원문: precedent-kr `민사/대법원/대법원_2003-07-25_2003다2918.md` (sha256 `e9c98ce95e40c024…`).
문장 대장: `docs/lease3/ledger/2003다2918.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2003Da2918

namespace I1

/-!
## 쟁점 2003다2918-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s10] 원문: "그들이 주택임대차보호법에 의하여 임대인의 지위를 당연히 승계하는 것은 아니며"

**미증명** (rule_gap): 법원은 임차인이 법인이어서 주민등록이라는 대항요건을 갖출 수 없다는 이유로 대항력(양수인의 임대인 지위 승계)을 부정했다. 법인 임차인은 규칙이 다루지 않고(Rules.lean 머리말), World에 임차인이 법인이라는 사실을 적을 필드가 없다. 판결문은 주민등록이 실제로 없었다고 말하지 않고 '갖출 수 없다'고만 하므로 w.registered = none으로 옮기면 구절보다 더 말하게 된다. 양수일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "임차인인 파산자는 법인으로" -/
  f1 : w.leased = true
  /-- [s10] 원문: "임대인 소외 1로부터 이 사건 임대주택을 양수" -/
  f2 : w.premises = .dwelling
  /-- [s10] 원문: "소외 2, 소외 3이 임대인 소외 1로부터 이 사건 임대주택을 양수하였더라도" -/
  f3 : w.rival = .transferee

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Housing w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2003Da2918
