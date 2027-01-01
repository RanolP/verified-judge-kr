import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2002-09-04 선고 2001두9370 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-09-04_2001두9370.md` (sha256 `9de1b863c4af66bd…`).
문장 대장: `docs/nts15/ledger/2001두9370.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2001Du9370

namespace I1

/-!
## 쟁점 2001두9370-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s13] 원문: "원고의 이 부분 상고이유도 받아들일 수 없다"

이 판결이 스스로 세운 법리로 증명함: registration_not_statement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "과세관청이 납세의무자에게 면세사업자등록증을 교부하고, 수년간 면세사업자로서 한 부가가치세 예정신고 및 확정신고를 받아들였다" -/
  f1 : w.reliedActs = [.bizRegistration, .other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고가 상고이유에서 내세우는 사유를 보태어 보더라도 마찬가지이므로" -/
  a1 : ¬ w.expressesView .other

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ AuthorityBreach w := by
  rintro ⟨⟨a, ha1, hm, hv⟩, _⟩
  simp [hf.f1] at ha1
  rcases ha1 with rfl | rfl
  · cases hm
  · exact ha.a1 hv

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.bizRegistration, .other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2001Du9370
