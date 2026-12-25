import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2001-11-09 선고 98두892 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-11-09_98두892.md` (sha256 `f01b99348b13b9d6…`).
문장 대장: `docs/ntc9/ledger/98두892.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C98Du892

namespace I2

/-!
## 쟁점 98두892-2 — 보정용

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s14] 원문: "위와 같은 방식에 의한 부과고지가 적법하다고 본 것은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고들이 납부할 상속세 총액" -/
  f1 : w.tax = some .inheritance
  /-- [s8] 원문: "공동상속인들인 원고들" -/
  f2 : w.coHeirs = true
  /-- [s8] 원문: "연대납세의무자별 고지세액 명세서를 첨부하여" -/
  f3 : w.heirListAttached = true
  /-- [s8] 원문: "원고들 각자에게 납세고지를 하였음" -/
  f4 : w.deliveredToEach = true

theorem holding (w : World) (hf : Findings w) : PerPersonSpecified w := by
  exact ⟨hf.f1, hf.f2, hf.f3, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .inheritance
    coHeirs := true
    heirListAttached := true
    deliveredToEach := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Notice.Cases.C98Du892
