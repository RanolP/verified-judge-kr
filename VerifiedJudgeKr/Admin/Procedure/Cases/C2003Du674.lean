import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2003-11-28 선고 2003두674 (임용거부처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2003-11-28_2003두674.md` (sha256 `251a7e03881a5f69…`).
문장 대장: `docs/admproc21/ledger/2003두674.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2003Du674

namespace I1

/-!
## 쟁점 2003두674-1 — 보정용

법원의 결론: 사전통지(제21조) 절차를 어기지 않았다
[s25] 원문: "이 사건 임용거부처분이 위법하지 않다고 본 결론은 정당하고, 거기에 상고이유로서 주장하는 바와 같은 이유불비, 행정절차법 소정의 사전통지제도에 관한 법리오해의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: refusal_not_adverse
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "각 임용거부처분을 한 사실" -/
  f1 : w.act = .refusal
  /-- [s13] 원문: "피고 인천광역시장은 1998. 8. 31." -/
  f2 : w.dispDate = 19980831

theorem holding (w : World) (hf : Findings w) : ¬ w.specialRefusal → ¬ NoticeUnlawful w := by
  exact fun hs => not_notice_of_not_adverse w (by simp [Adverse, hf.f1, hs])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .refusal
    dispDate := 19980831 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2003Du674
