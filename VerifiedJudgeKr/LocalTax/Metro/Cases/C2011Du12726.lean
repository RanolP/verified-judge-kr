import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2013-07-11 선고 2011두12726 (등록세등 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-07-11_2011두12726.md` (sha256 `68ee25d74d3215c5…`).
문장 대장: `docs/metro13/ledger/2011두12726.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2011Du12726

namespace I1

/-!
## 쟁점 2011두12726-1 — 보정용

법원의 결론: 중과하지 않는다
[s10] 원문: "이 사건 부동산등기에 대하여도 시행령 제102조 제7항이 적용된다고 판단한 것은 정당하고"

**미증명** (no_facts): MergerExcluded w에는 대통령령 제17447호(2002. 1. 1. 시행)가 적용된다는 것(On w 17447 20020101)이 필요한데, 판결문에 부동산등기일이 없고 적용 시행령을 '제n호로 개정된 것'이라고 적은 표기도 없다(표기는 '제21498호로 개정되기 전의 것'뿐이다). 또 Excepted w의 합병 제외 갈래에 필요한 처분의 근거(basis)를 말하는 인정사실·판단 구절이 판결 이유에 없다(제138조 제1항 제3호는 법령 문장 s8과 참조조문에만 나온다). 기존법인끼리의 합병(BothOld)과 합병 과정의 지점에 관계된 등기(fromMerger)는 법원의 판단으로 받았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 1. 1. 법률 제9924호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 9924
  /-- [m1] 원문: "구 지방세법 시행령(2009. 5. 21. 대통령령 제21498호로 개정되기 전의 것) 제102조 제7항" -/
  f2 : w.decreeBefore = some 21498
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s10] 원문: "주식회사 코오롱스포렉스의 종전 본점 소재지에 원고의 지점을 설치한 다음" -/
  f4 : w.eventKind = .branch

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "기존법인인 원고가 역시 기존법인인 주식회사 코오롱스포렉스를 흡수합병하여" -/
  a1 : BothOld w
  /-- [s10] 원문: "흡수합병하여 주식회사 코오롱스포렉스의 종전 본점 소재지에 원고의 지점을 설치한 다음 그때부터 5년 이내에 위 지점의 영업에 사용되던 부동산을 취득하여 마친 이 사건 부동산등기" -/
  a2 : w.fromMerger
  /-- [s10] 원문: "그때부터 5년 이내에 위 지점의 영업에 사용되던 부동산을 취득하여" -/
  a3 : Within5y w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : decreeHas w 17447 ∧ BothOld w ∧ w.fromMerger := by
  refine ⟨?_, ha.a1, ha.a2⟩
  simp [decreeHas, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9924
    decreeBefore := some 21498
    eventKind := .branch
    eventDate := some 20080101
    acqDate := some 20090101
    mergerDate := some 20080101
    ownIncDate := some 19900101
    otherIncDate := some 19900101
    fromMerger := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨⟨20080101, 19900101, 19900101, rfl, rfl, rfl, by decide, by decide⟩, by simp [model, World.base], ⟨20080101, 20090101, rfl, rfl, by decide, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2011Du12726
