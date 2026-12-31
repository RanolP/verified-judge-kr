import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2008-02-14 선고 2006다82601 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2008-02-14_2006다82601.md` (sha256 `7ee70c4a643fdf6d…`).
원심: 서울고등법원 2006-10-25 선고 2005나68396, precedent-kr `민사/하급심/서울고등법원_2006-10-25_2005나68396.md` (sha256 `26d4fe834d0d903a…`).
문장 대장: `docs/tort766/ledger/2006다82601.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2006Da82601

namespace I1

/-!
## 쟁점 2006다82601-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s20] 원문: "원고의 이 사건 손해배상채권의 시효기간이 10년이라고 한 원심의 판단은 위 법리에 따른 것이어서 정당하고"

이 판결이 스스로 세운 법리로 증명함: audit_act_excluded
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 2006-10-25 선고 2005나68396 · a99] 원문: "상법 제401조에 의한 손해배상책임을 묻는 원고의 청구원인에 기하여"
  상급심이 수긍함: [s20] "원고의 이 사건 손해배상채권의 시효기간이 10년이라고 한 원심의 판단은 위 법리에 따른 것이어서 정당하고" -/
  f1 : w.basis = .directorThirdParty

theorem holding (w : World) (hf : Findings w) : TenYearClaim w ∧ ¬ ShortLapsed w := by
  exact ⟨hf.f1, not_short_of_basis w (by simp [hf.f1])⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .directorThirdParty }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2006Da82601
