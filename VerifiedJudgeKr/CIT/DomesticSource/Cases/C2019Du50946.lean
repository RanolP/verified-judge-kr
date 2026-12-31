import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2022-02-10 선고 2019두50946 (경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-02-10_2019두50946.md` (sha256 `ecf6316c5e971979…`).
문장 대장: `docs/cit93/ledger/2019두50946.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2019Du50946

namespace I2

/-!
## 쟁점 2019두50946-2 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s33] 원문: "판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: territorial_patent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "국내 미등록 특허권에 대한 사용료" -/
  f2 : w.patentUnregisteredInKR = true
  /-- [s33] 원문: "한미조세협약의 해석" -/
  f3 : w.claimed = some .us
  /-- [s37] 원문: "위 사용료는 구 법인세법 제93조 제8호의 사용료소득에 해당함이 명백" -/
  f4 : w.asserted = .royalty
  /-- [s33] 원문: "국내 미등록 특허권에 대한 사용료" -/
  f5 : w.object = .patent

theorem holding (w : World) (hf : Findings w) : ¬ Taxable .territorial w := by
  apply not_taxable_of_source
  simp [Source, hf.f4, RoyaltySource, UsedInKorea, UsePlaceTreaty, hf.f5, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    patentUnregisteredInKR := true
    claimed := some .us
    asserted := .royalty
    object := .patent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2019두50946-3 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s38] 원문: "법인세법상 기타소득에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 규칙의 `.other`는 (차)목 요건(앞선 호에 들지 않음 ∧ (국내 관련 경제적 이익 ∨ 시행령 유사 소득))을 요구한다. 법원이 배척한 근거는 '8호 사용료소득에 해당함이 명백'과 '기타소득 요건의 증거 없음'이다. 앞의 것을 `inEarlierItem`으로 받으면 다툰 소득 구분을 전제로 받는 것이고, 뒤의 것은 반대 사실로 바꿀 수 없어 증명하지 않는다. 제8호 본문은 "국내에서 사용하거나 그 대가를 국내에서 지급하는 경우", 후문은 "국내에서 제조·판매 등에 사용된 경우"를 요건으로 한다. 이 요건을 보지 않고 권리의 대가이면 모두 제8호의 소득이라고 하는 규칙은 조문보다 넓고, 이 판결의 적용 문장(s37)에만 기댄다(2027-01 검토).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "기타소득으로서 국내원천소득에 해당한다고 주장하였으나" -/
  f1 : w.asserted = .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .other }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.DomesticSource.Cases.C2019Du50946
