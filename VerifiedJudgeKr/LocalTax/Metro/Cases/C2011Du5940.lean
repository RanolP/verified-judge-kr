import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2013-12-26 선고 2011두5940 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-12-26_2011두5940.md` (sha256 `d635338aa497480c…`).
문장 대장: `docs/metro13/ledger/2011두5940.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2011Du5940

namespace I1

/-!
## 쟁점 2011두5940-1 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s21] 원문: "구 지방세법 시행령 제101조 제2항의 정당한 사유가 있다는 원고의 주장을 배척한 결론에 있어서는 정당하다"

**미증명** (rule_gap): 법원은 주택건설용으로 취득한 토지를 유예기간 3년 안에 주택건설사업에 쓰지 못하거나 다른 용도(업무용 오피스텔)로 쓴 데 정당한 사유가 없다고 했다. Recaptured w의 NotUsedInTime은 '등기일부터 기한이 지날 때까지 직접 사용하지 않았다'만 옮겼고, 기한 안에 다른 업종에 사용·겸용한 경우의 추징과 합병 후 존속법인이 소멸법인의 중과 관련 지위를 승계한다는 법리(s11-s12)는 규칙에 없다. 판결문에는 등기일과 '그날까지 사용하지 않았다'고 인정한 날도 없어 NotUsedInTime을 날짜로 끌어낼 수 없고, 구절이 '사용하지 못하거나 다른 용도로 사용'이라는 택일 표현이어서 NotUsedInTime을 판단 전제로 받지도 않았다. Heavy w(본문 요건)도 등기일이 없어 시행령 버전(On w 11751 …)을 정할 수 없고 관계 요건(related)을 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (13개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 1. 1. 법률 제9924호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 9924
  /-- [m1] 원문: "구 지방세법 시행령(2009. 5. 21. 대통령령 제21498호로 개정되기 전의 것) 제101조 제1항 제5호" -/
  f2 : w.decreeBefore = some 21498
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s15] 원문: "일반과세율을 적용한 등록세 661,313,280원을 신고·납부하였다" -/
  f4 : w.tax = .registration
  /-- [s14] 원문: "2006. 10. 10. 주식회사 파크에이엠씨(이하 ‘파크에이엠씨’라고 한다)를 서울특별시 내에 설립하였다" -/
  f5 : w.eventKind = .establishment
  /-- [s14] 원문: "2006. 10. 10. 주식회사 파크에이엠씨(이하 ‘파크에이엠씨’라고 한다)를 서울특별시 내에 설립하였다" -/
  f6 : w.eventDate = some 20061010
  /-- [s14] 원문: "2006. 10. 10. 주식회사 파크에이엠씨(이하 ‘파크에이엠씨’라고 한다)를 서울특별시 내에 설립하였다" -/
  f7 : w.eventPlace = some .seoul
  /-- [s15] 원문: "2007. 2. 28. 이 사건 도시환경정비구역 내의 토지 중 일부인 이 사건 토지를 취득하면서" -/
  f8 : w.acqDate = some 20070228
  /-- [s14] 원문: "서울 중구 장교동 일대에 있는 이 사건 도시환경정비구역" -/
  f9 : w.propPlace = some .seoul
  /-- [s15] 원문: "파크에이엠씨는 2006. 12. 15. 주택건설사업자로 등록한 후 2007. 2. 28. 이 사건 도시환경정비구역 내의 토지 중 일부인 이 사건 토지를 취득하면서 그 용도를 주택건설용으로 하여" -/
  f10 : w.housing = true
  /-- [s18] 원문: "원고는 2007. 12. 5. 파크에이엠씨를 흡수합병하고" -/
  f11 : w.mergerDate = some 20071205
  /-- [s14] 원문: "원고는 2000. 3. 17. 서울특별시 내에 설립된 회사로서" -/
  f12 : w.ownIncDate = some 20000317
  /-- [s14] 원문: "2006. 10. 10. 주식회사 파크에이엠씨(이하 ‘파크에이엠씨’라고 한다)를 서울특별시 내에 설립하였다" -/
  f13 : w.otherIncDate = some 20061010

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "3년의 유예기간 내에 주택건설사업에 사용하지 못하거나 다른 용도로 사용한 것에 대하여 정당한 사유가 있었다고 볼 수는 없다" -/
  a1 : ¬ w.justCause

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TriggerMet w ∧ PropOk w ∧ ¬ w.justCause := by
  refine ⟨?_, ⟨.seoul, hf.f9, trivial, fun _ => rfl⟩, ha.a1⟩
  simp only [TriggerMet, hf.f5]
  exact ⟨.seoul, hf.f7, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9924
    decreeBefore := some 21498
    eventDate := some 20061010
    eventPlace := some .seoul
    acqDate := some 20070228
    propPlace := some .seoul
    housing := true
    mergerDate := some 20071205
    ownIncDate := some 20000317
    otherIncDate := some 20061010 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2011Du5940
