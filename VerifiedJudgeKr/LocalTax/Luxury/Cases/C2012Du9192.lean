import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 2013-10-24 선고 2012두9192 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-24_2012두9192.md` (sha256 `887a95fe29da08c9…`).
문장 대장: `docs/lux13/ledger/2012두9192.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C2012Du9192

namespace I2

/-!
## 쟁점 2012두9192-2 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s16] 원문: "앞서 본 법리와 기록에 비추어 살펴보면 원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): Golf.propBuilding은 GolfMemberDef의 w.memberCourse = true(회원제 골프장의 부동산)를 요구한다. 판결문에는 회원제 골프장에 중과한다는 법령 문장(s12, s13)만 있고 이 사건 골프장이 회원제 골프장이라고 인정한 구절이 없다. 과세 물건이 건축물(w.object = .building)이라는 것도 살수시설을 건축물로 보는 법적 평가로만 나온다. 적용 법률 버전과 등록 대상 범위(GolfScope)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 3. 31. 법률 제10221호로 전부 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 10221
  /-- [s22] 원문: "이 사건 살수시설에 대한 이 사건 재산세 등의 부과처분" -/
  f2 : w.tax = .property
  /-- [s15] 원문: "지방세법 제188조 제1항 제2호 (가)목에 따른 표준세율을 적용한 이 사건 처분" -/
  f3 : w.ground = .golf

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "위 송수관에 해당한다고 판단한 것은 정당하고" -/
  a1 : w.facility = true
  /-- [s15] 원문: "골프코스 등의 관리를 위하여 설치된 급·배수시설로서 골프장 용도에 직접 사용되므로" -/
  a2 : w.golfDirectUse
  /-- [s15] 원문: "체육시설법 시행령 제20조 제3항 제5호가 정한 구분등록 대상인 관리시설에 포함된다고 보아" -/
  a3 : w.registerTarget

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LawV w 4128 99999 19900101 99991231 ∧ LawV w 5615 99999 19990101 99991231 ∧ GolfScope w := by
  refine ⟨by simp [LawV, inForce, hf.f1], by simp [LawV, inForce, hf.f1], Or.inr ⟨hf.f2, Or.inl ⟨ha.a1, ha.a2⟩⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10221
    tax := .property
    ground := .golf
    facility := true
    golfDirectUse := True
    registerTarget := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Luxury.Cases.C2012Du9192
