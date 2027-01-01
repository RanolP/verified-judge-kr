import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1986-07-08 선고 86누204 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-07-08_86누204.md` (sha256 `9af4edd450bdfe56…`).
문장 대장: `docs/farm69/ledger/86누204.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C86Nu204

namespace I1

/-!
## 쟁점 86누204-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추었다
[s17] 원문: "원심의 판단 또한 당원의 위 견해를 따른 것으로 보이므로 정당하다"

이 판결이 스스로 세운 법리로 증명함: hired_labor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법 (1985.12.23. 법률 제3793호로 개정되기 전의것) 제5조" -/
  f1 : w.basis = .pit5d
  /-- [m2] 원문: "구 소득세법시행령 (1984.10.5. 대통령령 제11519호로 개정되기 전의것) 제14조 제3항" -/
  f2 : w.decreeBefore = some 11519
  /-- [s16] 원문: "원고가 같은 해 12.27 이 사건 토지를 소외 이향석에게 양도하고" -/
  f3 : w.transferDate = some 19831227
  /-- [s16] 원문: "1983.10.25 이 사건 토지인 이리시 신동 765의 1 대 624평방미터로 제자리 환지처분된 사실" -/
  f4 : w.replotDate = some 19831025
  /-- [s16] 원문: "원고가 1974.12.19 소외 김용국 및 소외 김장수로부터 각 매수하여 같은달 각 원고소유 명의의 등기까지 마친 농지세의 과세대상이 되는 토지이었는데 1980.12.12 시행된 이리시 제2토지구획정리사업으로 인하여 1983.10.25 이 사건 토지인 이리시 신동 765의 1 대 624평방미터로 제자리 환지처분된 사실, 원고가 같은 해 12.27 이 사건 토지를 소외 이향석에게 양도하고 같은달 29 위 소외인 명의의 등기가 마쳐진 사실, 원고는 위 환지전 토지들을 매수한 이래 채소등을 경작하는등 자경하여 오다가 1980.12.12 이리시 제2토지구획정리사업이 시행된 이후에도 1983.6.경까지는 위 토지들에 대하여 공사가 시행되지 아니하였으므로 계속하여 이를 자경하였던 사실" -/
  f5 : ∃ s, s ∈ w.spells ∧ (s.tiller = .owner ∨ s.tiller = .hired) ∧ s.start = 19741219 ∧ s.stop = 19830600

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "채소등을 경작하는등 자경하여 오다가" -/
  a1 : w.ownAccount

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  obtain ⟨s, hm, ht, h1, h2⟩ := hf.f5
  refine ⟨?_, not_excluded_of_before_1990 w hf.f1 ⟨_, hf.f3, by decide⟩⟩
  simp only [Requisite, hf.f1]
  refine ⟨years_of_mem w s hm ⟨?_, ?_⟩ (by rw [Spell.months, h1, h2]; decide), ?_, Or.inl ⟨⟨s, hm⟩, Or.inl (by simp [hf.f1])⟩⟩
  · rcases ht with ht | ht <;> rw [ht]
    · trivial
    · exact ⟨Or.inl hf.f1, ha.a1⟩
  · simp [HomeOk, hf.f1, ResidenceOff, VersionOff, hf.f2]
  · exact Or.inr (Or.inr (Or.inr ⟨hf.f1, by simp [VersionOn, hf.f2], 19831025, 19831227, hf.f4, hf.f3, by decide, by decide⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    decreeBefore := some 11519
    transferDate := some 19831227
    replotDate := some 19831025
    spells := [{ tiller := .owner, start := 19741219, stop := 19830600 }]
    ownAccount := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C86Nu204
