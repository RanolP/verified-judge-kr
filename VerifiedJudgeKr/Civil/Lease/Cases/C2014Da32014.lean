import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2017-01-12 선고 2014다32014 (청구이의)

원문: precedent-kr `민사/대법원/대법원_2017-01-12_2014다32014.md` (sha256 `c41668cdff2b5d86…`).
문장 대장: `docs/lease3/ledger/2014다32014.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2014Da32014

namespace I1

/-!
## 쟁점 2014다32014-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s15] 원문: "피고가 행사하지 못한 우선변제권의 한도 내에서는 원고에 대한 면책결정의 효력이 미치지 않고"

**미증명** (rule_gap): 쟁점은 개인회생절차의 면책결정이 주택임차인의 우선변제권 한도 내 보증금반환채권에 미치는지(구 개인채무자회생법 제46조 제1항, 제84조 제2항 단서 제1호)인데, 규칙에 개인회생·면책에 관한 법리가 없다. 판결문에는 인도·주민등록·확정일자의 날짜나 상대방 권리에 관한 인정사실도 없어(우선변제권이 있음을 전제로 삼았을 뿐) PriRequisites w의 요건을 옮길 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "주택임차인인 피고의 임대차보증금반환채권에 관하여 임대인인 원고" -/
  f1 : w.leased = true
  /-- [s15] 원문: "주택임차인인 피고" -/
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

end VJK.Civil.Lease.Cases.C2014Da32014
