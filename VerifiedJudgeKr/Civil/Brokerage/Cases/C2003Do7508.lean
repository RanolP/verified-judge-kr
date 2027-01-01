import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2004-03-25 선고 2003도7508 (부동산중개업법위반·도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_2004-03-25_2003도7508.md` (sha256 `22b9ae16fcddb72e…`).
문장 대장: `docs/broker33/ledger/2003도7508.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2003Do7508

namespace I1

/-!
## 쟁점 2003도7508-1 — 보정용

법원의 결론: 금지행위에 해당한다(죄가 성립한다)
[s8] 원문: "기존에 개설·등록한 위 중개사무소 외에 다른 중개사무소를 둔 것이므로 법 제11조 제1항 위반죄의 죄책을 면할 수 없다"

이 판결이 스스로 세운 법리로 증명함: office_sufficient
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "법 제11조 제1항 위반죄" -/
  f1 : w.charge = some .secondOffice
  /-- [s8] 원문: "공인중개사, (휴대전화번호 생략)’이라는 내용의 현수막을 붙여 놓았고" -/
  f2 : w.signShown = some true
  /-- [s8] 원문: "1평 정도의 돔형 천막을 설치한 다음 그 안에 플라스틱 탁자 1개와 의자 2개를 두고" -/
  f3 : w.enclosed = some true
  /-- [s8] 원문: "그 안에 플라스틱 탁자 1개와 의자 2개를 두고" -/
  f4 : w.furnished = some true
  /-- [s8] 원문: "중개사무소를 개설·등록하고 중개업을 영위하는 중개업자인 사실" -/
  f5 : w.registered = some true

theorem holding (w : World) (hf : Findings w) : Violation w := by
  simp only [Violation, hf.f1]
  exact ⟨hf.f5, Or.inl ⟨hf.f2, hf.f3, hf.f4⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .secondOffice
    signShown := some true
    enclosed := some true
    furnished := some true
    registered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2003Do7508
