import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1999-02-24 선고 97누3132 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-02-24_97누3132.md` (sha256 `52541da4bbf4da4d…`).
문장 대장: `docs/metro13/ledger/97누3132.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C97Nu3132

namespace I3

/-!
## 쟁점 97누3132-3 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s18] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고, 거기에 위의 정당한 사유 및 신의칙에 관한 법리오해나 사실오인의 위법이 있다고 할 수 없다"

**미증명** (no_facts): 이 사건 토지의 소재지(대도시 안)를 적은 문장이 판결문에 없어 `PropOk w`를 끌어낼 수 없다(피고가 부산광역시 동구청장이라는 당사자 표시뿐이다). 부동산 소재지 요건을 가정하면 본문 요건이 충족된다는 것만 부분 증명했다. 또 대통령령 제14041호 전의 주택건설사업(취득 후 3년 이내 착공분만 제외 업종)은 규칙이 `Recaptured`로 끌어내지 않고, 원고가 등록된 주택건설사업자인지도 사실 문장에 없다. 정당한 사유가 없다는 판단(a2)은 옮겼으나 부분 증명에 쓰이지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1993. 12. 27. 법률 제4611호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 4611
  /-- [m1] 원문: "구 지방세법시행령(1993. 12. 31. 대통령령 제14041호로 개정되기 전의 것) 제101조 제1항 제5호, 제2항, 제102조 제2항" -/
  f2 : w.decreeBefore = some 14041
  /-- [s24] 원문: "이 사건 등록세 중과처분이" -/
  f3 : w.tax = .registration
  /-- [s24] 원문: "구 지방세법 제138조 제1항 제3호가 대도시 내 법인의 부동산등기에 대한 등록세를 중과하도록 규정하고 있는 것은" -/
  f4 : w.basis = .metroCorp
  /-- [s17] 원문: "1990. 3. 19. 대도시 내에서 주택건설업 등을 목적으로 하여 설립된 법인인 원고가" -/
  f5 : w.eventKind = .establishment
  /-- [s17] 원문: "1990. 3. 19. 대도시 내에서 주택건설업 등을 목적으로 하여 설립된 법인인 원고가" -/
  f6 : w.eventDate = some 19900319
  /-- [s17] 원문: "1990. 11. 13. 주택건설 부지로 사용하기 위하여 맹지(盲地) 상태인 이 사건 토지(5필지의 대지, 면적 합계 1,014㎡)를 취득한 사실" -/
  f7 : w.acqDate = some 19901113
  /-- [s11] 원문: "이 사건 토지에 관한 원고 명의의 소유권이전등기는 개정 교육세법의 시행일(1991. 1. 1.) 이전인 1990. 11. 13.에 이루어졌다는 것" -/
  f8 : w.regDate = some 19901113
  /-- [s17] 원문: "원고가 이 사건 토지를 취득한 후 3년은 물론 4년이 경과되도록 주택건설의 착공에 나아가지 못한 것은" -/
  f9 : w.unusedUntil = some 19941113

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "주택건설 부지로 사용하기 위하여" -/
  a1 : w.related
  /-- [s17] 원문: "원고가 취득세 및 등록세 중과의 각 유예기간 내에 이 사건 토지를 주택건설에 사용하지 못한 데에 정당한 사유가 있다고 볼 수 없고" -/
  a2 : ¬ w.justCause
  /-- [s17] 원문: "1990. 3. 19. 대도시 내에서 주택건설업 등을 목적으로 하여 설립된 법인인 원고가" -/
  a3 : TriggerMet w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : PropOk w → Heavy w := by
  intro hp
  simp only [Heavy, hf.f4]
  refine ⟨ha.a3, hp, Or.inl (Or.inr (Or.inl ⟨⟨hf.f4, hf.f3⟩, ⟨?_, Or.inl ⟨19901113, ?_, by decide⟩⟩, ⟨19900319, 19901113, hf.f6, hf.f7, by decide, by decide⟩, ha.a1⟩))⟩
  · simp [decreeHas, hf.f2]
  · simp [taxDate, hf.f3, hf.f8]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4611
    decreeBefore := some 14041
    eventDate := some 19900319
    eventPlace := some .seoul
    acqDate := some 19901113
    regDate := some 19901113
    unusedUntil := some 19941113
    related := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨trivial, fun h => h, ⟨.seoul, rfl, trivial⟩⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.Metro.Cases.C97Nu3132
