import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울행정법원 2009-02-03 선고 2008구합22938 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2009-02-03_2008구합22938.md` (sha256 `6518dcc98b2d030d…`).
문장 대장: `docs/med66/ledger/2008구합22938.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2008GuHap22938

namespace I1

/-!
## 쟁점 2008구합22938-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 없다
[s41] 원문: "이를 의료행위에 해당한다고 볼 수 없다"

**미증명** (vocab_gap): 순환: 이 사건 검사가 의료행위인지가 유일한 다툼이고, ¬ medicalAct를 전제로 받으면 법원의 결론을 그대로 받는 것이다. 비접촉 측정이라 위해 우려가 없고 측정이 기계적이라는 밑사실을 담을 원자 필드가 없다. 처분사유가 서려면 의료행위여야 한다는 것까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고는 2008. 5. 19. 원고에게" -/
  f1 : w.dispDate = some 20080519
  /-- [s18] 원문: "의료법 제66조 제1항 제4호" -/
  f2 : w.ground = some .delegate
  /-- [s15] 원문: "2006. 12. 1.부터 2007. 5. 31.까지" -/
  f3 : w.actDate = some 20061201
  /-- [s16] 원문: "안압검사(이하 안경사가 비접촉성 안압계를 이용하여 한 안압검사를 ‘이 사건 검사행위’라 한다)를 실시하게 한 사실" -/
  f4 : w.ordered = some true
  /-- [s15] 원문: "안경사인" -/
  f5 : w.helper = some .layperson

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : SuspGroundMet w → w.medicalAct := by
  rintro ⟨_, g, hg, h⟩
  rw [hf.f2] at hg
  cases hg
  exact h.2.2.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20080519
    ground := some .delegate
    actDate := some 20061201
    ordered := some true
    helper := some .layperson }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2008GuHap22938
