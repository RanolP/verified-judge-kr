import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2011-04-28 선고 2008두15091 (등록세등 부과 처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-04-28_2008두15091.md` (sha256 `afa075bdb604c4d2…`).
문장 대장: `docs/metro13/ledger/2008두15091.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2008Du15091

namespace I1

/-!
## 쟁점 2008두15091-1 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s15] 원문: "원심의 이러한 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 법원이 판단한 것은 이 등기가 채권 보전·행사 목적의 등기(중과 제외)가 아니라는 것이고, 본문 요건은 다투어지지 않아 판결문에 사실이 다 적혀 있지 않다. (1) 본점이 옮겨 오기 전의 소재지가 없어 전입 경로(RouteOk)를 끌어낼 수 없고, 서울 밖 과밀억제권역에서 서울로 온 것이면 의정부시 부동산은 대상이 아니므로(2001두10974) PropOk도 끌어낼 수 없다. (2) 부동산 취득일(경락대금 납부일)이 없고 등기일만 있어 Within5y를 날짜로 끌어낼 수 없다. 5년 이내 취득이라는 것은 피고가 처분 이유로 본 내용으로만 나온다. (3) 본점과 관계되어 취득했다는 판단 구절(related)이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2005. 12. 31. 법률 제7843호로 개정되기 전의 것) 제131조 제1항(" -/
  f1 : w.lawBefore = some 7843
  /-- [m7] 원문: "구 지방세법 시행령(2008. 2. 29. 대통령령 제20708호로 개정되기 전의 것) 제102조 제2항(" -/
  f2 : w.decreeBefore = some 20708
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s13] 원문: "이 사건 소유권이전등기가 대도시 내로의 법인 본점의 전입 이후 5년 이내에 취득하는 부동산등기에 해당한다는 이유로 등록세를 중과하는 내용의 이 사건 처분을 한 사실" -/
  f4 : w.basis = .metroCorp
  /-- [s13] 원문: "등록세를 중과하는 내용의 이 사건 처분을 한 사실" -/
  f5 : w.tax = .registration
  /-- [s13] 원문: "대도시 내인 서울 마포구 서교동 소재 유아이빌딩으로 옮긴 후" -/
  f6 : w.eventKind = .relocation
  /-- [s12] 원문: "원고가 2004. 7. 6. 본점 소재지를" -/
  f7 : w.eventDate = some 20040706
  /-- [s13] 원문: "대도시 내인 서울 마포구 서교동 소재 유아이빌딩으로 옮긴 후" -/
  f8 : w.eventPlace = some .seoul
  /-- [s13] 원문: "대도시 내인 서울 마포구 서교동 소재 유아이빌딩으로 옮긴 후" -/
  f9 : w.moved = some true
  /-- [s13] 원문: "같은 대도시 내인 의정부시 신곡동 소재 이 사건 건물" -/
  f10 : w.propPlace = some .capital
  /-- [s13] 원문: "2005. 6. 30. 원고 명의로 소유권이전등기" -/
  f11 : w.regDate = some 20050630

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "이 사건 소유권이전등기는 원고가 이 사건 건물의 전매차익으로 임대차보증금 등 채권의 회수불능에 따른 손해를 만회할 목적에서 비롯된 것이므로 위 등록세 중과 제외대상에 해당하지 않는다" -/
  a1 : ¬ w.creditPurpose

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ CreditExcluded w ∧ (∃ p, w.propPlace = some p ∧ InMetro w p) := by
  refine ⟨fun h => ha.a1 h.2, .capital, hf.f10, Or.inr ⟨?_, Or.inl ⟨20050630, ?_, by decide⟩⟩⟩
  · simp [decreeHas, hf.f2]
  · simp [taxDate, hf.f5, hf.f11]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7843
    decreeBefore := some 20708
    eventKind := .relocation
    eventDate := some 20040706
    eventPlace := some .seoul
    moved := some true
    propPlace := some .capital
    regDate := some 20050630 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2008Du15091
