import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2018-05-30 선고 2017두46127 (퇴직급여등제한지급처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2018-05-30_2017두46127.md` (sha256 `a06d61ed472ad167…`).
문장 대장: `docs/opens65/ledger/2017두46127.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2017Du46127

namespace I1

/-!
## 쟁점 2017두46127-1 — 보정용

법원의 결론: 급여 감액사유에 해당한다
[s23] 원문: "이 사건 조항의 ‘금품 수수로 인하여 징계 해임된 경우’에 해당한다"

**미증명** (no_facts): 해임일이 판결문에 없어 제3호 시행(2005. 7. 1.) 뒤의 해임인지 사실로 확인할 수 없고, 감액한 급여분이 급여 전체인지 말하는 문장도 없다. 급여 전체이고 해임일이 그 뒤이면 감액사유에 해당한다는 것만 부분증명했다. 다툰 점인 금품을 준 행위는 부분증명에 들어 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "원고가 금품 수수로 인하여 징계 해임된 경우에 해당한다고 본" -/
  f1 : w.reason = some .removal
  /-- [s20] 원문: "를 위반하였다’는 이유로 해임되었다" -/
  f2 : ∃ d, w.removedOn = some d
  /-- [s21] 원문: "‘원고 배우자의 금품 교부행위’는 원고에 대한 징계사유로 삼을 수 없지만 ‘원고의 금품 교부행위’가 지방공무원법 제55조 및 제주특별자치도 공무원 행동강령 제9조 위반에는 해당하고, 그 사유만으로도 해임이 적법하게 유지될 수 있다는 이유로" -/
  f3 : w.misconducts = some [.gave .dutyOrPost]
  /-- [s20] 원문: "지방공무원인 원고는" -/
  f4 : w.scheme = some .civil

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.part = some .whole → (∀ d, w.removedOn = some d → 20050701 ≤ d) → Ground w .amended := by
  intro hp h
  obtain ⟨d, hd⟩ := hf.f2
  exact Or.inr (Or.inr ⟨hf.f1, ⟨d, hd, Or.inl ⟨Or.inl (Or.inl ⟨hp, hf.f4⟩), h d hd⟩⟩, Or.inl hp, _, hf.f3, ⟨_, List.mem_singleton.mpr rfl, trivial⟩, Or.inl fun m hm => by simp at hm; subst hm; trivial⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .removal
    removedOn := some 20150101
    misconducts := some [.gave .dutyOrPost]
    scheme := some .civil }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2017Du46127
