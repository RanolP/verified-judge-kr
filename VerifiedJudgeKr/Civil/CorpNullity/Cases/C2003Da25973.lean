import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2004-08-30 선고 2003다25973 (약정금)

원문: precedent-kr `민사/대법원/대법원_2004-08-30_2003다25973.md` (sha256 `77020c041f0f5ed0…`).
문장 대장: `docs/corpnull429/ledger/2003다25973.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2003Da25973

namespace I1

/-!
## 쟁점 2003다25973-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "원고에 대한 개별적인 최고절차를 다하였는지 여부를 가려본 다음에 피고의 회사분할에도 불구하고 여전히 피고가 원고에 대한 변제책임을 지는지 여부를 판단하였어야 할 것인데"

**미증명** (court_undetermined): 개별 최고를 했는지를 심리하지 않았다는 이유로 파기환송하여, 분할되는 회사가 책임을 면했는지의 결론을 남겼다. 책임 제한의 결의 방식과 조항까지만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "분할되는 회사인 피고" -/
  f1 : w.respondent = some .divided
  /-- [s6] 원문: "분할계획서를 작성하여 2001. 3. 16. 정기주주총회에서 특별결의에 의한 승인을 얻은 다음" -/
  f2 : w.route = some .resolution
  /-- [s6] 원문: "위 각 신설회사가 피고의 채무 중에서 출자받은 재산에 관한 채무만을 승계하여 부담한다는 원칙에 따라" -/
  f3 : w.clause = some .contributed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.route = some .resolution ∧ ClauseValid w := by
  exact ⟨hf.f2, Or.inl hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .divided
    route := some .resolution
    clause := some .contributed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2003Da25973
