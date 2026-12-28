import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2019-09-09 선고 2019후10746 (권리범위확인(디))

원문: precedent-kr `특허/대법원/대법원_2019-09-09_2019후10746.md` (sha256 `4a947a415aafeda5…`).
문장 대장: `docs/design33/ledger/2019후10746.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2019Hu10746

namespace I1

/-!
## 쟁점 2019후10746-1 — 보정용

법원의 결론: 소가 부적법하다
[s9] 원문: "이 사건 심결의 취소를 구하는 이 사건 소는 법률상 이익이 없어 부적법하다"

이 판결이 스스로 세운 법리로 증명함: scope_alive
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "디자인보호법 제122조" -/
  f1 : w.scopeKind.isSome = true
  /-- [s9] 원문: "이 사건 소가 상고심에 계속 중이던 2019. 5. 6. 이 사건 등록디자인(디자인 등록번호 생략)의 존속기간이 만료되어 소멸하였으므로" -/
  f2 : w.endedDuringSuit = true

theorem holding (w : World) (hf : Findings w) : SuitInadmissible w := by
  exact Or.inr (Or.inr ⟨hf.f1, hf.f2⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scopeKind := some .positive
    endedDuringSuit := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C2019Hu10746
