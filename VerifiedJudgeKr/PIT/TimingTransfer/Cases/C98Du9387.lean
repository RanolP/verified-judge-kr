import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2000-02-25 선고 98두9387 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-02-25_98두9387.md` (sha256 `a2b08aa208a84759…`).
문장 대장: `docs/pit39/ledger/98두9387.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C98Du9387

namespace I1

/-!
## 쟁점 98두9387-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (other): 다툼은 반환한 2억 7천만 원의 위약금 채권이 회수불능인지이고, 그 판단은 NotAttributed의 uncollectible 갈래 그 자체라 순환이다. 해약일(1991. 12. 5.)을 기준일로 보던 부분 증명은 2012년에 신설된 시행령 §50①1의2를 1991년에 적용한 것이라 뺐다(당시 구 §57⑨는 지급받은 날).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "계약금을 금 750,000,000원으로 하되" -/
  f1 : w.item = Item.penalty
  /-- [s9] 원문: "1991. 12. 5. 소외 회사의 위약을 이유로 위 매매계약을 해제" -/
  f2 : w.breach = some 19911205
  /-- [s9] 원문: "계약금 및 이미 지급된 중도금(약속어음 중 기결제된 금액)은 원고에게 위약금으로 귀속되는 것으로 약정" -/
  f3 : w.depositForfeited = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.penalty
    breach := some 19911205
    depositForfeited := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C98Du9387
