import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1991-04-12 선고 90누10315 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-04-12_90누10315.md` (sha256 `4f2665ec01ccf891…`).
문장 대장: `docs/pit96/ledger/90누10315.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C90Nu10315

namespace I1

/-!
## 쟁점 90누10315-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "기준시가에 의하여 양도차익을 산정한 피고의 이사건 과세처분은 정당하다고 판단한 것은 위 취지에 따른 것으로서 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 부동산이 1987.12.23. 수원지방법원에서의 임의경매절차에 의하여 소외 1에게 경락되어 동인에게 소유권이 이전된 사실" -/
  f1 : w.transferDate = some 19871223
  /-- [s9] 원문: "원고의 소유였던 이 사건 부동산" -/
  f2 : w.asset = .realty
  /-- [s9] 원문: "경락인이 법인이 아닌 소외 1이므로" -/
  f3 : w.transferredTo = .individual
  /-- [s9] 원문: "원고가 소득세법 제95조 소정의 양도차액예정신고나 같은 법 제100조의 과세표준확정신고를 하지 아니하였음을 자인하는 이상" -/
  f4 : w.prelim = .none
  /-- [s9] 원문: "원고가 소득세법 제95조 소정의 양도차액예정신고나 같은 법 제100조의 과세표준확정신고를 하지 아니하였음을 자인하는 이상" -/
  f5 : w.final = .none
  /-- [s9] 원문: "기준시가에 의하여 양도차익을 산정한 피고의 이사건 과세처분" -/
  f6 : w.assessed = .standard

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "경락인이 법인이 아닌 소외 1이므로 위 시행령 제170조 제4항 제1호에 해당하지 아니하고" -/
  a1 : ¬ PublicConfirmed w
  /-- [s9] 원문: "원고가 소론과 같이 경락대금배당표, 등기부등본을 세무당국에 제출하였다 하여 이로써 양도 및 취득가액 모두를 확인할 수 있는 증빙서류를 제출하였다고 볼 수 없으며" -/
  a2 : ¬ w.filingConfirmed
  /-- [s9] 원문: "동조 동항 제2호에 해당한다고 볼 자료도 없으며" -/
  a3 : ¬ DirectiveGround w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w := by
  simp only [Lawful, hf.f6]
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f2⟩
  have hD : ¬ EraD w := fun h => by have h2 := h.2; simp [LawHas, Has, hf.f1] at h2
  refine Or.inl ⟨hS, not_filing_of_not_confirmed w hD ha.a2, ?_⟩
  rintro (⟨_, hp | hp⟩ | ⟨hd, _⟩)
  · exact ha.a1 hp.2.2
  · exact ha.a3 hp
  · exact hD hd

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19871223
    assessed := .standard }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨?_, ?_, ?_⟩⟩
  · simp [PublicConfirmed, model, World.base]
  · simp [model, World.base]
  · rintro ⟨_, _, _, ⟨p, h⟩ | ⟨a, h⟩⟩ <;> simp [model, World.base] at h

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C90Nu10315
