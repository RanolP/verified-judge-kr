import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2016-10-27 선고 2016두43091 (양도소득세부과처분취소[이른바 3자간 등기명의신탁 관계에서 소득세법상 주택보유자])

원문: precedent-kr `세무/대법원/대법원_2016-10-27_2016두43091.md` (sha256 `b33ba93f514e06b0…`).
제1심: 서울행정법원 2015-11-12 선고 2015구단52794, precedent-kr `세무/하급심/서울행정법원_2015-11-12_2015구단52794.md` (sha256 `59f06c5cd9180da0…`).
문장 대장: `docs/pit104/ledger/2016두43091.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2016Du43091

namespace I1

/-!
## 쟁점 2016두43091-1 — 검증용(사후 검증)

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s22] 원문: "이 사건 조항에 따라 장기보유 특별공제를 배제하고 중과세율을 적용한 이 사건 처분이 적법하다고 판단한 것은 정당하고"

**미증명** (rule_gap): 다툼은 명의신탁자가 매매계약의 당사자인지(계약명의신탁인지 3자 간 등기명의신탁인지, 상고이유 제1점 s9~s11)와 3자 간 등기명의신탁한 주택을 명의신탁자의 주택 수에 넣는지(s14~s22)이다. 앞의 것은 종합해 정하는 평가라 사실에서 끌어낼 규칙이 없고, 전제로 받으면 다툰 핵심을 전제하는 순환이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "이 사건 조항에 따라 장기보유 특별공제를 배제하고 중과세율을 적용한 이 사건 처분" -/
  f1 : w.applied = .multiHouse 3
  /-- [제1심 서울행정법원 2015-11-12 선고 2015구단52794 · b9] 원문: "2009. 2. 20. 양도한 후"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f2 : w.transferDate = some 20090220

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .multiHouse 3
    transferDate := some 20090220 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2016Du43091
