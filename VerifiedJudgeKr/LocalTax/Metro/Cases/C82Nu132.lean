import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1982-09-28 선고 82누132 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-09-28_82누132.md` (sha256 `84d8744c9a389adc…`).
문장 대장: `docs/metro13/ledger/82누132.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C82Nu132

namespace I1

/-!
## 쟁점 82누132-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s15] 원문: "원고법인의 이건 건물에 관한 보존등기는 원고 법인의 위 지점설치 후 5년 이내에 취득한 부동산등기임이 명백하여 위 지방세법의 규정에 의한 중과세의 대상이 된다고 할 것이니"

**미증명** (no_facts): (1) 이 사건 등기(1980. 8. 6.)에 적용되는 1977. 9. 20.~1985. 8. 25. 시행령에서 규칙(AfterScope 셋째 갈래)은 '직접 그 업무에 사용하기 위하여 취득'(ownUse)을 요구한다. 법원은 고정재산적 부동산의 취득등기를 중과한다는 취지를 말한 뒤 사실(임대업을 목적사업으로 하는 원고가 건물을 신축해 대부분 임대하고 일부를 서울지점 사무실로 사용)을 들고 곧바로 '지점설치 후 5년 이내에 취득한 부동산등기임이 명백하여' 중과 대상이라고 했을 뿐, 이 건물이 직접 업무에 사용하기 위한 것이라고 판단한 구절이 없다. (2) 지점이 인적·물적 설비를 갖춘 곳(branchSubstance)이라는 판단 구절도 없다(지점설치등기 사실과 건물 일부를 지점 사무실로 쓴다는 사실만 있다). 부분 증명: 부동산 소재지 요건과 적용 시행령 버전.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "지방세법 제138조 제1항 제3호의 규정을 전후단으로 나누어 후단의 경우는 중과세의 대상이 되지 않는다고 해석할 근거도 없으므로" -/
  f1 : w.basis = .metroCorp
  /-- [s15] 원문: "이건 건물에 관한 보존등기는 원고 법인의 위 지점설치 후 5년 이내에 취득한 부동산등기임이 명백하여 위 지방세법의 규정에 의한 중과세의 대상이 된다" -/
  f2 : w.tax = .registration
  /-- [s14] 원문: "원고 법인은 1978.4.7 서울특별시 동대문구 답십리동 171에 지점설치등기를 하였는데" -/
  f3 : w.eventKind = .branch
  /-- [s14] 원문: "원고 법인은 1978.4.7 서울특별시 동대문구 답십리동 171에 지점설치등기를 하였는데" -/
  f4 : w.eventDate = some 19780407
  /-- [s14] 원문: "원고 법인은 1978.4.7 서울특별시 동대문구 답십리동 171에 지점설치등기를 하였는데" -/
  f5 : w.eventPlace = some .seoul
  /-- [s14] 원문: "위 답십리동 171은 지번이 변경되어 답십리 3동 463으로 되었고 위 답십리 3동 463의 1 대 2,236평 4홉은 원고 회사 소유의 토지이며 원고 회사는 위 답십리 3동 463의 1에서 분할된 답십리 3동 463의 19 대 3,465평방미터 지상에 건평 1,295평 6홉 9작의 이 사건 건물을 신축하여" -/
  f6 : w.propPlace = some .seoul
  /-- [s15] 원문: "1980.8.6 소유권보존등기를 한 후" -/
  f7 : w.regDate = some 19800806
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.decreeAsOf = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.lawBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고 법인의 위 지점설치 후 5년 이내에 취득한 부동산등기임이 명백하여" -/
  a1 : Within5y w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : PropOk w ∧ Off w 11751 19850826 ∧ On w 8697 19770920 := by
  have ht : taxDate w = some 19800806 := by simp [taxDate, hf.f2, hf.f7]
  refine ⟨⟨.seoul, hf.f6, trivial, fun _ => rfl⟩, Or.inr ⟨19800806, ht, by decide⟩, ?_, Or.inl ⟨19800806, ht, by decide⟩⟩
  simp [decreeHas, hf.f8]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    eventDate := some 19780407
    eventPlace := some .seoul
    propPlace := some .seoul
    regDate := some 19800806
    acqDate := some 19800806 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨⟨19780407, 19800806, rfl, rfl, by decide, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C82Nu132
