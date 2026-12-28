import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2010-03-25 선고 2009두21345 (치과의사면허자격정지및경고처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2010-03-25_2009두21345.md` (sha256 `a398c80597e7e887…`).
문장 대장: `docs/med66/ledger/2009두21345.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2009Du21345

namespace I1

/-!
## 쟁점 2009두21345-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 없다
[s16] 원문: "‘치료효과를 보장하는 등 소비자를 현혹할 우려가 있는 내용의 광고’에 해당한다고 볼 수는 없다고 할 것이다"

**미증명** (vocab_gap): 순환: 이 사건 광고가 "소비자를 현혹할 우려가 있는 내용의 광고"인지가 다툰 점이고 규칙에서는 otherBreach라는 평가로만 받을 수 있다. 광고의 문구·매체·참고한 책자 등 밑의 사실을 옮길 어휘와, 광고를 전체적 인상으로 판단한다는 법리가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고는 2008. 10. 14. 원고에 대하여" -/
  f1 : w.dispDate = some 20081014
  /-- [s12] 원문: "의료법 제56조 제2항 제2호에 규정된 ‘소비자를 현혹할 우려가 있는 내용의 의료광고’에 해당한다는 이유로 치과의사면허자격정지처분을 한 사실" -/
  f2 : w.ground = some .other
  /-- [s12] 원문: "자신의 의료기관 인터넷 홈페이지에 임플란트 시술과 관련하여" -/
  f3 : w.actor = some .self

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20081014
    ground := some .other
    actor := some .self }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2009Du21345
