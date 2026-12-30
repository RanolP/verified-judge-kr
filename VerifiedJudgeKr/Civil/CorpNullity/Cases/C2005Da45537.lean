import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2006-09-14 선고 2005다45537 (주주명부명의개서이행)

원문: precedent-kr `민사/대법원/대법원_2006-09-14_2005다45537.md` (sha256 `d2cafc1413eed7ec…`).
문장 대장: `docs/corpnull429/ledger/2005다45537.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2005Da45537

namespace I1

/-!
## 쟁점 2005다45537-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "원고를 비롯한 이중양수인들 상호간의 우선순위를 가려본 다음 과연 원고에게 귀속될 주식이 존재하는지를 먼저 살펴보았어야 할 것임에도"

**미증명** (court_undetermined): 대법원은 이중양수인들 사이의 우선순위를 정하지 않고 심리미진으로 파기환송했다. 더 심리할 것: 양도인의 양도대상 보유주식 총수, 확정일자 있는 통지·승낙의 선후(s16~s17).
-/

end I1

namespace I2

/-!
## 쟁점 2005다45537-2 — 검증용(사후 검증)

법원의 결론: 회사에 대한 관계에서 주식 양수인이 주주가 아니다
[s13] 원문: "소외 2에 대한 주식 양도행위 및 그에 기한 명의개서가 반사회적 법률행위로서 무효라고 판단한 조치는 정당하다"

**미증명** (rule_gap): 법원은 민법 제103조(배임적 이중양도에 적극 가담)로 양도를 무효라고 했다. 규칙(HoldsShares)은 양도의 합의와 제335조 제3항의 제한만 보고 양도행위 자체의 무효 사유를 담고 있지 않다. 주권 미발행과 6월 경과가 함께 인정되었다면 규칙은 소외 2가 주주라는 반대 결론을 냈을 것이나, 판결문에 그 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "다시 소외 2에게 대물변제 명목으로 피고 회사의 주식을 양도한 다음" -/
  f1 : w.transferMade = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferMade := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2005Da45537
