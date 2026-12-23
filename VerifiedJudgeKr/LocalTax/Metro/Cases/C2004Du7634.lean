import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2005-08-19 선고 2004두7634 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-08-19_2004두7634.md` (sha256 `da0df0412d4eef60…`).
문장 대장: `docs/metro13/ledger/2004두7634.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2004Du7634

namespace I2

/-!
## 쟁점 2004두7634-2 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s28] 원문: "원심의 위와 같은 판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 등록세 중과요건에 관한 법리오해 등의 위법이 있다고 할 수 없으므로"

**미증명** (no_facts): 고양지점을 설치한 곳(고양시 주엽동)이 대도시(과밀억제권역)에 든다고 말한 인정사실 구절이 없다. '대도시 내 지점'이라는 말은 법령 문장(s9)에만 나온다. 그래서 `TriggerMet w`의 소재지 요건(`eventPlace`, `InMetro`)을 채울 수 없다. 부대상고 대상인 건물의 등기일·취득일도 판결문에 없다. 지점 요건(`BranchOk w`)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m15] 원문: "구 지방세법(1998. 12. 31. 법률 제5615호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 5615
  /-- [m17] 원문: "구 지방세법시행령(1998. 12. 31. 대통령령 제15982호로 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 15982
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s27] 원문: "법 제138조 제1항 제3호 소정의 '지점의 설치'로 봄이 상당하다고 판단하였다" -/
  f4 : w.basis = .metroCorp
  /-- [s26] 원문: "등록세 중과의 요건이 되는" -/
  f5 : w.tax = .registration
  /-- [s15] 원문: "1995. 11. 27. 임차건물인 고양시 주엽동 35 소재 유화프라자 1층에 위 고양지점을 설치한 사실" -/
  f6 : w.eventKind = .branch
  /-- [s15] 원문: "1995. 11. 27. 임차건물인 고양시 주엽동 35 소재 유화프라자 1층에 위 고양지점을 설치한 사실" -/
  f7 : w.eventDate = some 19951127
  /-- [s24] 원문: "사업자등록상으로는 '일산지점'에서 '고양지점'으로 상호 및 사업장 소재지를 변경하여 이전하는 형식을 취하였으나" -/
  f8 : w.branchRegistered = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "실질적으로는 새로운 영업소인 '원고 은행 고양지점'을 설치한 것이므로" -/
  a1 : w.branchSubstance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : BranchOk w := by
  exact ⟨ha.a1, Or.inl hf.f8⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5615
    decreeBefore := some 15982
    eventKind := .branch
    eventDate := some 19951127
    branchRegistered := some true
    branchSubstance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Metro.Cases.C2004Du7634
