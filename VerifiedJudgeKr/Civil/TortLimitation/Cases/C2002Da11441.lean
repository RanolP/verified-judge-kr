import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2002-06-14 선고 2002다11441 (양수금)

원문: precedent-kr `민사/대법원/대법원_2002-06-14_2002다11441.md` (sha256 `d07f117835b3ad75…`).
문장 대장: `docs/tort766/ledger/2002다11441.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2002Da11441

namespace I1

/-!
## 쟁점 2002다11441-1 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s17] 원문: "원심의 판단은 이와 같은 법리에 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: separate_claims
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "피고의 불법행위로 인한 손해배상청구를 선택적으로 추가한" -/
  f1 : w.basis = .tort
  /-- [s14] 원문: "2000. 2. 23. 피고의 불법행위로 인한 손해배상청구를 선택적으로 추가한 이 사건 준비서면을 제출하였음은 기록상 명백하므로" -/
  f2 : w.claimDate = some 20000223

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "1996. 12. 20.에는 동일인 대출한도 초과로 인하여 손해가 발생하였다는 사실 및 그 가해자를 알았다고 할 것인데" -/
  a1 : ∃ k, w.knewOn k ∧ k ≤ 19961220

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  obtain ⟨k, hk, hle⟩ := ha.a1
  exact lapsed_of_short w (short_lapsed_intro w k 20000223 hf.f1 hk hf.f2 (addYears_lt_of_le hle (by decide)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20000223
    knewOn := fun d => d = 19961220 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨⟨19961220, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2002Da11441
