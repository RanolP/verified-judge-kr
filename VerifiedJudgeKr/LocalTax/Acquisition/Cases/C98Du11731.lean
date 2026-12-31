import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2000-03-16 선고 98두11731 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-03-16_98두11731.md` (sha256 `c5a3caa77c103b8c…`).
원심: 부산고등법원 1998-06-17 선고 97구15098, precedent-kr `세무/하급심/부산고등법원_1998-06-17_97구15098.md` (sha256 `beb3c2bc1dccc1ca…`).
문장 대장: `docs/acq7/ledger/98두11731.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C98Du11731

namespace I2

/-!
## 쟁점 98두11731-2 — 보정용

법원의 결론: 성립하지 않는다
[s16] 원문: "원심판결에는 상고이유에서 지적하는 바와 같은 법리오해의 위법이 있고"

**미증명** (rule_gap): 다툼은 과점주주가 된 뒤 주주로부터 취득할 때 이미 갖고 있던 주식분까지 과세할 수 있는지(시행령 제78조 제1항의 효력)이다. 과세 범위(과세표준)를 정하는 규칙이 없다. 처분이 취득일로 본 1995. 12. 14.의 취득은 주주에게서 양도받은 것이어서(a10) 기존 보유분을 두고 fromShareholder를 거짓으로 적으면 그 취득 행위의 사실과 어긋나고 다툼의 답이 값에 숨는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "소외 회사 설립 당시 발행된 주식" -/
  f1 : w.subject = .shares

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Acquisition.Cases.C98Du11731
