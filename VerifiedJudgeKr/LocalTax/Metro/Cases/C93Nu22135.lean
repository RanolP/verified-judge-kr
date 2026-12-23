import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1994-05-10 선고 93누22135 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-05-10_93누22135.md` (sha256 `91d0f193873fabbb…`).
문장 대장: `docs/metro13/ledger/93누22135.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C93Nu22135

namespace I1

/-!
## 쟁점 93누22135-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s16] 원문: "이 사건 부동산등기 모두가 등록세중과세율의 적용대상이 아니라고 본 판단결과는 옳으므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법 (1993.12.27. 법률 제4611호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 4611
  /-- [m6] 원문: "구 지방세법시행령 (1993.12.31. 대통령령 제14041호로 개정되기 전의 것) 제101조 제2항" -/
  f2 : w.decreeBefore = some 14041
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s15] 원문: "같은 법 제138조 제1항 제3호 소정의 대도시 내에서의 법인의 지점설치에 따른 부동산등기로 보고 중과세율을 적용하여 한 이 사건 과세처분" -/
  f4 : w.basis = .metroCorp
  /-- [s16] 원문: "이 사건 부동산등기 모두가 등록세중과세율의 적용대상이 아니라고 본 판단결과" -/
  f5 : w.tax = .registration
  /-- [s15] 원문: "같은 법 제138조 제1항 제3호 소정의 대도시 내에서의 법인의 지점설치에 따른 부동산등기로 보고 중과세율을 적용하여 한 이 사건 과세처분" -/
  f6 : w.eventKind = .branch
  /-- [s13] 원문: "1991. 12. 1자로 수원세무서장에게 법인 사업자등록을 함으로써 지점을 설치하고" -/
  f7 : w.eventDate = some 19911201
  /-- [s13] 원문: "1991. 12. 1자로 수원세무서장에게 법인 사업자등록을 함으로써 지점을 설치하고" -/
  f8 : w.branchRegistered = some true
  /-- [s13] 원문: "이 사건 백화점 건물을 신축하여 1991. 11. 18. 소유권보존등기를 마치고" -/
  f9 : w.regDate = some 19911118

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "도·소매업진흥법의 규정에 의한 대규모소매점개설허가를 받아 이 사건 토지 및 건물을 당해 업종에 직접 사용한 경우에 해당한다" -/
  a1 : w.exemptIndustry
  /-- [s15] 원문: "이 사건 토지 및 건물을 당해 업종에 직접 사용한 경우에 해당한다" -/
  a2 : w.directUse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ExemptUse w := by
  exact ⟨ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4611
    decreeBefore := some 14041
    eventKind := .branch
    eventDate := some 19911201
    branchRegistered := some true
    regDate := some 19911118
    exemptIndustry := True
    directUse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C93Nu22135
