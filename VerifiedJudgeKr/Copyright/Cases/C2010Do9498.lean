import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2011-04-28 선고 2010도9498 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2011-04-28_2010도9498.md` (sha256 `04d7b1c2fcf7731b…`).
문장 대장: `docs/copyright/ledger/2010도9498.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2010Do9498

namespace I1

/-!
## 쟁점 2010도9498-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s19] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

**미증명** (rule_gap): 번역 자막을 넣은 DVD가 2차적저작물인지(새로운 창작성)가 다툼이다. 원심의 "새로운 창작성을 부가하는 것"이 곧 그 판단이고, 번역 자막 삽입이면 창작성이 있다는 일반 법리가 판결문에 없다. 공연·무허락은 부분 증명.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "손님들에게 공연하여" -/
  f1 : w.playedToCustomersInShop
  /-- [s18] 원문: "사단법인 한국영상산업협회로부터 허락을 받지 않고" -/
  f2 : ¬ w.holderLicense

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Uses w .performance ∧ Unpermitted w .performance := by
  exact ⟨.shopScreening hf.f1, .noLicense hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    playedToCustomersInShop := True
    holderLicense := False }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2010Do9498
