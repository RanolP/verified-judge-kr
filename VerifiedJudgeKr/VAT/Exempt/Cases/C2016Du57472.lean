import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2017-04-13 선고 2016두57472 (부가가치세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2017-04-13_2016두57472.md` (sha256 `498cba9cc4fc2c5d…`).
문장 대장: `docs/vat26/ledger/2016두57472.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2016Du57472

namespace I1

/-!
## 쟁점 2016두57472-1 — 검증용(사후 검증)

법원의 결론: 면세 대상이다
[s19] 원문: "부가가치세가 면제되는 교육용역으로 봄이 타당하다"

**미증명** (rule_gap): 쟁점은 박물관 및 미술관 진흥법에 따라 등록한 박물관이 시행령 제30조의 '그 밖의 비영리단체'인지다. 판결(§1 가)은 '다른 법령에 따라 설립된 비영리단체라도 평생교육을 주된 목적으로 하는 평생교육기관으로서 주무관청의 지도·감독을 받으면 해당한다'는 일반 법리를 말하지만, 이 박물관의 '주된 목적'과 '비영리'는 그 성격 규정만 있고 그것을 정할 사실·규칙이 없다. 이 법리는 EducationExempt의 예외(lifelongEducationBody)로 옮겼으나, 이 박물관이 거기에 든다는 것은 다툼이 된 성격 규정이라 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "유리만들기 체험학습 프로그램을 운영하여" -/
  f1 : w.activity = .teaching

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .teaching }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2016Du57472
