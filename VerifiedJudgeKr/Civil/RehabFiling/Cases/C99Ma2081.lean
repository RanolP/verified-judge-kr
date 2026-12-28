import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 1999-07-26 선고 99마2081 (회사정리절차개시·회사재산보전처분)

원문: precedent-kr `민사/대법원/대법원_1999-07-26_99마2081.md` (sha256 `76bf85410a1c7c74…`).
문장 대장: `docs/rehab152/ledger/99마2081.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C99Ma2081

namespace I1

/-!
## 쟁점 99마2081-1 — 보정용

법원의 결론: 추후 보완신고를 받아들여야 한다
[s11] 원문: "특별항고인의 추완신고는 하자가 치유되어 그 정리채권은 특별한 사정이 없는 한 그 기일에서 조사되어야 할 것임에도"

이 판결이 스스로 세운 법리로 증명함: late_no_objection
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "회사정리법(이하 '법'이라고 한다) 제127조 제1항에 정한 책임을 질 수 없는 사유에 대한 소명자료가 부족하다는 이유로 각하결정을 하였고" -/
  f1 : w.act = .cra
  /-- [s10] 원문: "일반조사기일인 1998. 11. 19. 이전인 같은 달 17. 정리회사에 대한 분양대금반환 채권을 정리채권으로 신고하였고" -/
  f2 : w.filedOn = some 19981117
  /-- [s10] 원문: "재판장이 관리인과 출석한 이해관계인에게 채권신고기간 마감 후 조사기일 이전에 신고된 정리채권 및 정리담보권을 조사기일에서 함께 조사함에 관하여 이의 유무를 물었던바, 관리인 및 이해관계인들이 별다른 이의를 하지 아니하였음을 알 수 있다" -/
  f3 : w.noObjectionToLate = some true

theorem holding (w : World) (hf : Findings w) : SupplementOK w := by
  exact Or.inl (Or.inl ⟨hf.f1, hf.f3⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    filedOn := some 19981117
    noObjectionToLate := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C99Ma2081
