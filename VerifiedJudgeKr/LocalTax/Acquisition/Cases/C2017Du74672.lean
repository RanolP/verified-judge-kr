import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2018-04-26 선고 2017두74672 (취득세부과처분일부취소)

원문: precedent-kr `세무/대법원/대법원_2018-04-26_2017두74672.md` (sha256 `ff1ebdedbadafec8…`).
문장 대장: `docs/acq7/ledger/2017두74672.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2017Du74672

namespace I1

/-!
## 쟁점 2017두74672-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s19] 원문: "취득세의 세율은 이 사건 조항에 따른 세율이라고 봄이 타당하다"

이 판결이 스스로 세운 법리로 증명함: inherit_unregistered
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "이 사건 부동산" -/
  f1 : w.subject = .property
  /-- [s16] 원문: "망인의 상속인들로서" -/
  f2 : w.cause = .inheritance
  /-- [s15] 원문: "2013. 3. 28. 사망하였다" -/
  f3 : w.date = 20130328
  /-- [s15] 원문: "지상 4층 다세대주택(이하 ‘이 사건 부동산’이라고 한다)" -/
  f4 : w.farmland = some false
  /-- [s15] 원문: "지상 4층 다세대주택(이하 ‘이 사건 부동산’이라고 한다)" -/
  f5 : w.asset = some .house

theorem holding (w : World) (hf : Findings w) : InheritanceRate w 28 ∧ ¬ BaseRateSpecial w := by
  exact ⟨⟨hf.f1, hf.f2, by rw [hf.f3]; decide, Or.inl ⟨hf.f4, rfl⟩⟩, by simp [BaseRateSpecial, hf.f1, hf.f5]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .inheritance
    date := 20130328
    farmland := some false
    asset := some .house }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2017Du74672
