import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2015-01-29 선고 2014두41343 (법무사자격불인정처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2015-01-29_2014두41343.md` (sha256 `c53fa5000b4c0698…`).
문장 대장: `docs/admproc21/ledger/2014두41343.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2014Du41343

namespace I1

/-!
## 쟁점 2014두41343-1 — 검증용(사후 검증)

법원의 결론: 행정절차법의 처분 절차가 적용되지 않는다
[s13] 원문: "이 사건 처분에 행정절차법이 적용되지 아니한다고 본 원심의 판단이 정당한 이상"

**미증명** (other): 순환: 법무사자격 인정이 시행령 제2조 제9호의 시험·검정 결과에 따른 사항이고 성질상 행정절차가 곤란·불필요한 사항인지가 다툼이다. 분야(w.subject = .exam)와 w.unfit·w.equivalent를 말하는 구절은 모두 그 결론 문장이어서 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 처분일인 2013. 9. 3." -/
  f1 : w.dispDate = 20130903

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := 20130903 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2014Du41343
