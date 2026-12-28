import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2023-02-23 선고 2021후10473 (권리범위확인(디))

원문: precedent-kr `특허/대법원/대법원_2023-02-23_2021후10473.md` (sha256 `3272ae6fa1923a87…`).
문장 대장: `docs/design33/ledger/2021후10473.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2021Hu10473

namespace I1

/-!
## 쟁점 2021후10473-1 — 보정용

법원의 결론: 예외 규정의 근거가 된 공지디자인에 기초한 자유실시디자인 주장은 허용되지 않는다
[s26] 원문: "선행디자인 2로부터 쉽게 창작할 수 있는 자유실시디자인이어서 권리범위에 속하지 않는다는 주장은 허용되지 않는다"

이 판결이 스스로 세운 법리로 증명함: grace_free_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "2018. 10. 24. 선행디자인 2와 동일한 디자인을 등록출원하여" -/
  f1 : w.filed = some 20181024
  /-- [s9] 원문: "선행디자인 2는 2018. 10. 23. 그 제품 사진이 온라인판매업체에 이메일로 송부됨으로써 공지되었는데" -/
  f2 : w.firstDisclosed = some 20181023
  /-- [s10] 원문: "신규성 상실의 예외 규정이 적용된다는 취지의 답변서" -/
  f3 : w.graceInvoked = some true
  /-- [s9] 원문: "원고의 침대용 헤드 제품에 관한 원심 판시 선행디자인 2" -/
  f4 : w.ownDesign = some true
  /-- [s10] 원문: "답변서와 이를 증명할 수 있는 서류를 제출하였고" -/
  f5 : w.statedLater = some .invalidityAnswer
  /-- [s10] 원문: "선행디자인 1, 2에 관하여 디자인보호법 제36조 제1항의 신규성 상실의 예외 규정이 적용된다는 취지의 답변서" -/
  f6 : w.claimedThis = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.officialPublication = none
  /-- [s9] 원문: "선행디자인 2는 2018. 10. 23. 그 제품 사진이 온라인판매업체에 이메일로 송부됨으로써 공지되었는데" -/
  f8 : w.priorDate = some 20181023

theorem holding (w : World) (hf : Findings w) : FreeUseBarred w := by
  refine ⟨⟨_, hf.f1, by decide⟩, hf.f3, hf.f4, Or.inl ⟨_, hf.f1, by decide⟩, ?_, ?_, Or.inr (Or.inl hf.f6), Or.inr ?_⟩
  · refine ⟨_, _, hf.f1, hf.f2, by decide, Or.inl (by decide), ?_⟩
    intro p hp
    rw [hf.f8] at hp
    cases hp
    decide
  · exact ⟨_, hf.f1, Or.inr (Or.inr (Or.inl ⟨by decide, by simp [hf.f5]⟩))⟩
  · simp [hf.f7]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20181024
    firstDisclosed := some 20181023
    graceInvoked := some true
    ownDesign := some true
    statedLater := some .invalidityAnswer
    claimedThis := some true
    priorDate := some 20181023 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C2021Hu10473
