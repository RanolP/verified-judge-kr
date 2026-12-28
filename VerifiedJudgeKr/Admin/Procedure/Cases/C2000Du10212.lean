import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2001-05-08 선고 2000두10212 (시정명령등취소)

원문: precedent-kr `일반행정/대법원/대법원_2001-05-08_2000두10212.md` (sha256 `7c9ce57a78da412c…`).
문장 대장: `docs/admproc21/ledger/2000두10212.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2000Du10212

namespace I1

/-!
## 쟁점 2000두10212-1 — 보정용

법원의 결론: 행정절차법의 처분 절차가 적용되지 않는다
[s23] 원문: "공정거래위원회의 의결·결정을 거쳐 행하는 사항에는 행정절차법의 적용이 제외되게 되어 있으므로"

이 판결이 스스로 세운 법리로 증명함: fair_trade
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "피고 전원회의는 종결된 심의를 재개함이 없이 원고의 위반사실에 '판매가격 합의'를 추가하여 이 부분에 대하여도 시정조치 및 과징금납부명령을 하기로 의결한 사실" -/
  f1 : w.subject = .fairTrade

theorem holding (w : World) (hf : Findings w) : ¬ Covered w := by
  intro h
  exact h.2.2.1 (by simp [ExcludedSubject, hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .fairTrade }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2000Du10212
