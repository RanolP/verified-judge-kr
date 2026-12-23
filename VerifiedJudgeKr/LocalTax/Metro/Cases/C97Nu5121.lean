import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1998-11-27 선고 97누5121 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-11-27_97누5121.md` (sha256 `1c33e76ce7207483…`).
문장 대장: `docs/metro13/ledger/97누5121.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C97Nu5121

namespace I2

/-!
## 쟁점 97누5121-2 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s11] 원문: "위와 같은 원심의 인정·판단은 관계 증거와 기록 및 앞서 본 법리에 비추어 정당한 것으로 수긍이 되고"

**미증명** (no_facts): 이 사건 토지 및 건물의 소재지(대도시 안)를 적은 문장이 판결문에 없어 `PropOk w`를 끌어낼 수 없다(피고가 서울특별시 구로구청장이라는 당사자 표시뿐이다). 부동산 소재지 요건을 가정하면 본문 요건이 충족된다는 것만 부분 증명했다. 또 대통령령 제14041호 전의 주택건설사업(취득 후 3년 이내 착공분만 제외 업종)은 규칙이 `Recaptured`로 끌어내지 않고, 원고가 등록된 주택건설사업자인지도 사실 문장에 없다. 정당한 사유가 없다는 판단(a2)은 옮겼으나 부분 증명에 쓰이지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1993. 12. 27. 법률 제4611호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 4611
  /-- [m1] 원문: "구 지방세법시행령(1993. 12. 31. 대통령령 제14041호로 개정되기 전의 것) 제101조 제1항 제5호, 제2항, 제102조 제2항" -/
  f2 : w.decreeBefore = some 14041
  /-- [s10] 원문: "취득세 및 등록세 중과의 각 유예기간 내에" -/
  f3 : w.tax = .registration
  /-- [m1] 원문: "구 지방세법(1993. 12. 27. 법률 제4611호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f4 : w.basis = .metroCorp
  /-- [s10] 원문: "1990. 2. 9. 대도시 내에서 주택건설업 등을 목적으로 하여 설립된 원고 회사가" -/
  f5 : w.eventKind = .establishment
  /-- [s10] 원문: "1990. 2. 9. 대도시 내에서 주택건설업 등을 목적으로 하여 설립된 원고 회사가" -/
  f6 : w.eventDate = some 19900209
  /-- [s10] 원문: "1990. 2. 9. 대도시 내에서 주택건설업 등을 목적으로 하여 설립된 원고 회사가 같은 해 6. 13. 연립주택을 건축하기 위하여 이 사건 토지 및 건물을 취득하고" -/
  f7 : w.acqDate = some 19900613
  /-- [s10] 원문: "1990. 2. 9. 대도시 내에서 주택건설업 등을 목적으로 하여 설립된 원고 회사가 같은 해 6. 13. 연립주택을 건축하기 위하여 이 사건 토지 및 건물을 취득하고 같은 해 8. 8. 그 소유권이전등기를 먼저 경료한 뒤" -/
  f8 : w.regDate = some 19900808
  /-- [s10] 원문: "원고가 이 사건 토지 및 건물을 취득한 후 3년은 물론 4년이 경과되도록 주택건설에 착공조차 하지 못한 것은" -/
  f9 : w.unusedUntil = some 19940613

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "연립주택을 건축하기 위하여 이 사건 토지 및 건물을 취득하고" -/
  a1 : w.related
  /-- [s10] 원문: "취득세 및 등록세 중과의 각 유예기간 내에 주택건설에 착공 내지 사용하지 못한 데에 정당한 사유가 있다고 볼 수 없고" -/
  a2 : ¬ w.justCause
  /-- [s10] 원문: "1990. 2. 9. 대도시 내에서 주택건설업 등을 목적으로 하여 설립된 원고 회사가" -/
  a3 : TriggerMet w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : PropOk w → Heavy w := by
  intro hp
  simp only [Heavy, hf.f4]
  refine ⟨ha.a3, hp, Or.inl (Or.inr (Or.inl ⟨⟨hf.f4, hf.f3⟩, ⟨?_, Or.inl ⟨19900808, ?_, by decide⟩⟩, ⟨19900209, 19900613, hf.f6, hf.f7, by decide, by decide⟩, ha.a1⟩))⟩
  · simp [decreeHas, hf.f2]
  · simp [taxDate, hf.f3, hf.f8]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4611
    decreeBefore := some 14041
    eventDate := some 19900209
    eventPlace := some .seoul
    acqDate := some 19900613
    regDate := some 19900808
    unusedUntil := some 19940613
    related := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨trivial, fun h => h, ⟨.seoul, rfl, trivial⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Metro.Cases.C97Nu5121
