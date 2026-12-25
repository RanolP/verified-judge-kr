import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1995-10-12 선고 95누9365 (갑종근로소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-10-12_95누9365.md` (sha256 `e1e97069d0b93889…`).
문장 대장: `docs/cit67/ledger/95누9365.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C95Nu9365

namespace I1

/-!
## 쟁점 95누9365-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s9] 원문: "위 횡령금액에 대한 회수가능성 여부가 위 소득처분의 당부를 좌우하는 것은 아니라고 할 것이다"

**미증명** (no_facts): 빠진 사실: 대표이사 소외 1이 실질상 피용자가 아니라는 구절, 또는 법인이 횡령액 채권을 묵인·포기했다는 구절. 이 판결은 피용자 예외를 다루지 않았다. 같은 원자 사실(대표이사·횡령·상여)은 2002두9254에서 유출이 아닌 것으로 끝났다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고 회사의 대표이사로서" -/
  f1 : w.position = some .registeredRep
  /-- [s8] 원문: "그 차액을 횡령하였고" -/
  f2 : w.gain = some .misappropriated
  /-- [s8] 원문: "소외 1에 대한 상여로 소득처분" -/
  f3 : w.disposed = some .bonus

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Insider w ∧ Received w := by
  exact ⟨Or.inl hf.f1, by simp [Received, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .registeredRep
    gain := some .misappropriated
    disposed := some .bonus }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C95Nu9365
