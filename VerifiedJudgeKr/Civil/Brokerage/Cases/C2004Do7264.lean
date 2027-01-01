import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2005-01-14 선고 2004도7264 (부동산중개업법위반·도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_2005-01-14_2004도7264.md` (sha256 `63f5493b72f45e07…`).
문장 대장: `docs/broker33/ledger/2004도7264.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2004Do7264

namespace I1

/-!
## 쟁점 2004도7264-1 — 보정용

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s11] 원문: "중개업을 영위하는 사무소에 해당한다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: second_office
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "다른 중개사무소를 두었으므로 부동산중개업법 제11조 제1항 위반의 죄책" -/
  f1 : w.charge = some .secondOffice
  /-- [s11] 원문: "중개사무소의 상호와 전화번호가 적힌 현수막을 붙여 놓았고" -/
  f2 : w.signShown = some true
  /-- [s11] 원문: "천막 등 외부와 차단되는 시설을 갖추고 있지 않았던 사실" -/
  f3 : w.enclosed = some false

theorem holding (w : World) (hf : Findings w) : ¬ w.officeDespite → ¬ Violation w := by
  intro hs
  simp [Violation, SecondOffice, hf.f1, hf.f3, hs]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .secondOffice
    signShown := some true
    enclosed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2004Do7264
