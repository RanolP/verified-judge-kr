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

이 판결이 스스로 세운 법리로 증명함: grace_from_branch
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (13개) -/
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
  /-- [s15] 원문: "원고는 이 사건 토지와 건물에 대한 부동산등기 이후 대규모소매업 경영을 목적으로 지점을 설치하고" -/
  f9 : ∃ t, w.regDate = some t ∧ t < 19911201
  /-- [s13] 원문: "같은 해 6. 24. 원고 명의로 대규모소매점개설허가를 받아 독자적으로 이 사건 백화점 전부를 경영하기에 이르렀다" -/
  f10 : w.industry = some .retailLicensed
  /-- [s13] 원문: "같은 해 6. 24. 원고 명의로 대규모소매점개설허가를 받아 독자적으로 이 사건 백화점 전부를 경영하기에 이르렀다" -/
  f11 : w.useMode = some .selfRun
  /-- [s13] 원문: "같은 해 6. 24. 원고 명의로 대규모소매점개설허가를 받아 독자적으로 이 사건 백화점 전부를 경영하기에 이르렀다" -/
  f12 : w.usedFrom = some 19920624
  /-- [s13] 원문: "원고는 수도권을 비롯한 지방에 백화점을 개설, 운영하기로 하여" -/
  f13 : w.housing = false

theorem holding (w : World) (hf : Findings w) : Excepted w := by
  obtain ⟨t, ht, hlt⟩ := hf.f9
  have hx : taxDate w = some t := by simp [taxDate, hf.f5, ht]
  refine Or.inr ⟨hf.f4, Or.inl ⟨⟨?_, by simp [hf.f11]⟩, Or.inr (Or.inl ⟨19911201, 19920624, ⟨t, hx, Or.inl ⟨⟨hf.f4, hf.f5⟩, hf.f6, hf.f7, hlt⟩⟩, hf.f12, by decide⟩), ?_⟩⟩
  · simp only [ExemptIndustry, hf.f10]
    exact ⟨Or.inr ⟨14041, hf.f2, by decide⟩, Or.inl (by simp [decreeLacks, hf.f2])⟩
  · rintro ⟨_, _, _, h, _⟩
    rw [hf.f13] at h
    cases h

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
    industry := some .retailLicensed
    useMode := some .selfRun
    usedFrom := some 19920624 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C93Nu22135
