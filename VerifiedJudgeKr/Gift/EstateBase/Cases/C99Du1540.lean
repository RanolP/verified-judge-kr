import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1999-05-11 선고 99두1540 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-05-11_99두1540.md` (sha256 `ffc8a11e8f50c155…`).
문장 대장: `docs/inh13/ledger/99두1540.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C99Du1540

namespace I1

/-!
## 쟁점 99두1540-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "소외 1과 흥인산업 사이의 재산출연의 원인관계가 밝혀지기 전에는 위 금 673,100,000원의 용도가 객관적으로 명백한 것이라고 단정할 수 없다"

**미증명** (court_undetermined): 673,100,000원의 용도가 명백하다는 원심 판단을 법리오해·심리미진으로 파기환송했다. 대법원은 재산출연의 원인관계가 밝혀지기 전에는 단정할 수 없다고 했을 뿐 용도가 명백한지, 산입할 금액이 있는지 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "구 상속세법(1991. 11. 30. 법률 제4410호로 개정되기 전의 것, 이하 같다) 제7조의2" -/
  f1 : w.lawBefore = some 4410
  /-- [s8] 원문: "대금 3,053,080,000원에 매도하고" -/
  f2 : w.source = .disposal
  /-- [s8] 원문: "1989. 8. 28. 소외 주식회사 동화기업(이하 동화기업이라고 한다)에게 소외 1 소유의 대전 유성구 (주소 생략) 대 2.404㎡(이하 이 사건 토지라고 한다)를 대금 3,053,080,000원에 매도하고" -/
  f3 : w.actTiming = .on 19890828

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4410
    source := .disposal
    actTiming := .on 19890828 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C99Du1540
