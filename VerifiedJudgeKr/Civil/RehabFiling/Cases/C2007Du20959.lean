import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2010-01-28 선고 2007두20959 (근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-01-28_2007두20959.md` (sha256 `743316e43742a97d…`).
문장 대장: `docs/rehab152/ledger/2007두20959.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2007Du20959

namespace I1

/-!
## 쟁점 2007두20959-1 — 검증용(사후 검증)

법원의 결론: 개시 전의 원인으로 생긴 회생채권(정리채권)이 아니다
[s14] 원문: "이 사건 횡령금에 대한 원천징수분 근로소득세 채권은 회사정리절차개시 이후에 성립·확정된 조세채권으로서 구 회사정리법상 정리채권에 해당하지 않는다고 판단하고"

이 판결이 스스로 세운 법리로 증명함: bonus_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 횡령금을 소외 1에 대한 상여로 소득처분" -/
  f1 : w.cause = some .bonusNotice
  /-- [s14] 원문: "1999. 1. 8. 정리회사 소외 8 회사(소외 2 회사가 2002. 7. 23. 소외 8 회사로 상호가 변경되었다)에 대한 회사정리절차가 개시되었는데" -/
  f2 : w.commence = some 19990108
  /-- [s14] 원문: "2005. 4. 4. 소외 8 회사에게 소득금액변동통지(이하 ‘이 사건 소득금액변동통지’라 한다)를 하였으므로" -/
  f3 : ∃ d, w.causeOn = some d ∧ 20050404 ≤ d

theorem holding (w : World) (hf : Findings w) : ¬ Rehab118 w := by
  obtain ⟨d, hd, hge⟩ := hf.f3
  intro h1
  simp only [Rehab118, hf.f1, CauseBefore, hf.f2, hd, Before] at h1
  rcases h1 with h | ⟨h, _⟩
  · exact absurd (Nat.lt_of_le_of_lt hge h) (by decide)
  · subst h; exact absurd hge (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .bonusNotice
    commence := some 19990108
    causeOn := some 20050404 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2007Du20959
