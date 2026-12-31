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

이 판결이 스스로 세운 법리로 증명함: decree78_1_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "소외 회사 설립 당시 발행된 주식" -/
  f1 : w.subject = .shares
  /-- [원심 부산고등법원 1998-06-17 선고 97구15098 · a10] 원문: "그 설립 당시 발행주식 10,000주 가운데, 원고가 4,000주"
  상급심에서 파기·배척되지 않음: 당사자 사이에 다툼이 없거나 원심이 인정한 처분의 경위다. 대법원은 명의신탁 주장을 배척한 원심의 사실인정을 수긍했고(s8) 시행령의 효력만 파기 사유로 삼았다. -/
  f2 : ¬ w.fromShareholder
  /-- [원심 부산고등법원 1998-06-17 선고 97구15098 · a10] 원문: "1995. 12. 14. 소외 3이 소외 8로부터 그의 소유주식 500주를 양도받음으로써"
  상급심에서 파기·배척되지 않음: 원심이 인정한 처분의 경위이고 상고심에서 다투어지지 않았다. -/
  f3 : w.date = 19951214

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  intro h
  simp only [Liable, hf.f1] at h
  obtain ⟨_, _, _, _, _, hs, _⟩ := h
  exact hf.f2 (hs (by rw [hf.f3]; decide) (by rw [hf.f3]; decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    date := 19951214 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Acquisition.Cases.C98Du11731
