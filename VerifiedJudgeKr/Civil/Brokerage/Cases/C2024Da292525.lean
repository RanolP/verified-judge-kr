import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2025-11-13 선고 2024다292525 (매매대금등)

원문: precedent-kr `민사/대법원/대법원_2025-11-13_2024다292525.md` (sha256 `d34635852a70baa4…`).
문장 대장: `docs/broker33/ledger/2024다292525.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2024Da292525

namespace I1

/-!
## 쟁점 2024다292525-1 — 검증용(사후 검증)

법원의 결론: 주의의무 위반이 없다
[s23] 원문: "이 사건 특약사항에 따른 소외 1 회사의 임대차보증금 반환채무 인수의 법적 성격까지 조사ㆍ확인하여 이를 원고에게 설명해야 할 의무가 있다거나"

**미증명** (rule_gap): 채무인수의 법적 성격을 가리는 것은 법률사무여서 공인중개사의 확인·설명사항이 아니라는 법리가 규칙에 없다. 규칙은 그 밖의 사항을 dutyItem 판단으로만 받고, 그것이 바로 다투어진 점이다. 원고가 매도인이어서 규칙의 확인·설명의무 위반은 성립하지 않는다는 부분만 증명했으나 법원이 든 이유와는 다르다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 대구 동구 소재 아파트 (동호수 생략)(이하 ‘이 사건 부동산’이라 한다)의 소유자로서" -/
  f1 : w.object = some .building
  /-- [s9] 원문: "원고는 공인중개사인 피고의 중개로" -/
  f2 : w.dealRole = some .intermediary
  /-- [s12] 원문: "소외 1 회사에 이 사건 부동산에 관한 소유권이전등기를 마쳐주었다" -/
  f3 : w.clientSide = some .transferor

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ ExplanationBreach w := by
  intro h
  have h2 := h.2.1
  rw [hf.f3] at h2
  cases h2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    dealRole := some .intermediary
    clientSide := some .transferor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024다292525-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s25] 원문: "그릇된 정보를 전달하였다는 등의 특별한 사정이 있는지를 구체적으로 살펴보았어야 할 것인데도 이에 관하여 충분히 심리하지 않은 채"

**미증명** (court_undetermined): 그릇된 정보를 전달했는지 등을 더 심리하라며 파기환송하여, 피고의 제30조 제1항 책임이 있는지는 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 공인중개사인 피고의 중개로" -/
  f1 : w.defendant = some .broker

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .broker }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2024Da292525
