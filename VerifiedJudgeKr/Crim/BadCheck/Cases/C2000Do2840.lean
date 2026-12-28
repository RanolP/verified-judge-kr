import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2000-09-05 선고 2000도2840 (부정수표단속법위반·사기·교통사고처리특례법위반·도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_2000-09-05_2000도2840.md` (sha256 `45c4c3944ea5546c…`).
문장 대장: `docs/badcheck2/ledger/2000도2840.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2000Do2840

namespace I1

/-!
## 쟁점 2000도2840-1 — 보정용

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s10] 원문: "무죄를 선고한 제1심판결을 유지한 원심의 조치는 옳고"

이 판결이 스스로 세운 법리로 증명함: issue_is_delivery
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 거래정지처분 후 수표 발행의 점" -/
  f1 : w.charge = .illegal
  /-- [s10] 원문: "그 선일자 수표상의 당초 발행일만을 수표 소지인의 양해 아래 고친 날" -/
  f2 : w.act = some .corrected

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  exact not_offense_of_not_issued w (Or.inr hf.f1) (by simp [Issued, hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .illegal
    act := some .corrected }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2000Do2840
