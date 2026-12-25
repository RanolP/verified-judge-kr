import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-07-25 선고 2013다203529 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-07-25_2013다203529.md` (sha256 `78f622b71ecfbdfb…`).
문장 대장: `docs/tort766/ledger/2013다203529.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da203529

namespace I2

/-!
## 쟁점 2013다203529-2 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s13] 원문: "원고들의 손해배상청구권의 소멸시효는 망인들이 사망한 날로부터 5년이 경과한 때에 이미 완성되었다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "망인들이 1950. 10.경 양평 부역혐의 희생사건에서 희생되었음은 앞에서 본 바와 같으므로, 이러한 사실관계를 위 법리에 비추어 살펴보면, 원고들의 손해배상청구권의 소멸시효는 망인들이 사망한 날로부터 5년이 경과한 때에" -/
  f1 : w.basis = .tort
  /-- [s9] 원문: "피고 소속 군경 등이" -/
  f2 : w.debtor = .state
  /-- [s16] 원문: "원고들이 2012. 3. 7. 피고를 상대로 이 사건 소를 제기함으로써 자신들의 권리를 행사한 사실" -/
  f3 : w.claimDate = some 20120307
  /-- [s16] 원문: "정리위원회가 2009. 2. 16. 망인들에 대한 이 사건 진실규명결정을 하였고" -/
  f4 : w.truthFindingDate = some 20090216

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "망인들이 1950. 10.경 양평 부역혐의 희생사건에서 희생되었음은 앞에서 본 바와 같으므로" -/
  a1 : ∃ t, w.tortOn t ∧ t ≤ 19501231

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w ∧ LateAfterRelief w := by
  refine ⟨?_, ⟨20090216, 20120307, Or.inr (Or.inr ⟨hf.f2, hf.f4⟩), hf.f3, by decide⟩⟩
  obtain ⟨t, ht, hle⟩ := ha.a1
  refine lapsed_of_long w (long_lapsed_intro w t 20120307 hf.f1 ht hf.f3 ?_)
  rw [longYears_of_public_debtor w (by simp [hf.f2])]
  exact addYears_lt_of_le hle (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 20120307
    truthFindingDate := some 20090216
    tortOn := fun d => d = 19501015 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨⟨19501015, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2013Da203529
