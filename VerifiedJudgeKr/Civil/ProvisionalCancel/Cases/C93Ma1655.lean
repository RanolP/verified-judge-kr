import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1993-12-27 선고 93마1655 (제소명령각하결정에대한재항고)

원문: precedent-kr `민사/대법원/대법원_1993-12-27_93마1655.md` (sha256 `44834881413ee7e3…`).
문장 대장: `docs/prov288/ledger/93마1655.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C93Ma1655

namespace I1

/-!
## 쟁점 93마1655-1 — 보정용

법원의 결론: 신청할 자격이 있다
[s10] 원문: "채무자를 대위하여 이 사건 가처분결정에 대한 본안의 제소명령을 신청할 수 있다"

이 판결이 스스로 세운 법리로 증명함: subrogation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "신청인들은 채무자인 위 회사의 채권자로서 위 회사를 대위하여" -/
  f1 : w.applicant = some .subrogee
  /-- [s7] 원문: "위 처분금지가처분결정에 대한 본안의 제소명령을 신청하였지만" -/
  f2 : w.remedy = some .cancel
  /-- [s7] 원문: "본안의 제소명령을 신청하였지만" -/
  f3 : w.ground = some .order

theorem holding (w : World) (hf : Findings w) : Standing w := by
  simp [Standing, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applicant := some .subrogee
    remedy := some .cancel
    ground := some .order }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C93Ma1655
