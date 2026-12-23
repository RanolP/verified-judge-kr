import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2008-02-14 선고 2007두15780 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-02-14_2007두15780.md` (sha256 `6c98188bcd8982ed…`).
문장 대장: `docs/gift45/ledger/2007두15780.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2007Du15780

namespace I1

/-!
## 쟁점 2007두15780-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "그 명의자의 의사와는 관계없이 실질소유자로 주장되는 소외 1의 일방적인 행위로 개설이 이루어졌다고 볼 여지도 충분하다고 할 것이고"

**미증명** (court_undetermined): 대법원은 증권계좌가 소외 1의 일방적인 행위로 개설되었다고 '볼 여지도 충분하다'고만 하고, 합의가 있었다는 원심 판단을 심리미진·채증법칙 위반으로 파기환송했다(s14, s16). 일방적으로 이루어졌다는 인정(consent = some false)도, 합의가 있었다는 인정도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780
  /-- [s13] 원문: "이 사건 각 부과처분의 대상이 된 주식거래는" -/
  f2 : w.asset = .share

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    asset := .share }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2007Du15780
