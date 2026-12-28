import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1994-09-30 선고 94다21337 (해고무효확인)

원문: precedent-kr `민사/대법원/대법원_1994-09-30_94다21337.md` (sha256 `801f394f101d7c03…`).
문장 대장: `docs/cba32/ledger/94다21337.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C94Da21337

namespace I1

/-!
## 쟁점 94다21337-1 — 검증용(사후 검증)

법원의 결론: 그 조항이 더는 근로관계를 규율하지 않는다
[s23] 원문: "다시 2차례에 걸친 불법적인 쟁의행위를 함에 따라 위 약정의 효력은 당연히 상실되었다고 봄이 상당하다"

**미증명** (other): 순환: 쟁의책임 면제 약정이 해제조건의 성취로 실효되었는지, 곧 약정에 그런 조건이 있었는지가 바로 다툰 점이다. NotPersists는 노사가 정한 조건이 찼다는 사실(after = expiredByTerms)이 있으면 서지만 이를 전제로 받지 않았다. Lapsed는 유효기간 만료와 해지만 다룬다. 쟁의책임 면제 조항에 맞는 Clause 값도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "1987.6.5. 그 무렵 발생한 노조측의 불법적인 집단행동에 대한 민형사상 일체의 쟁의책임을 불문에 붙이기로 하되" -/
  f1 : w.concludedOn = some 19870605

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    concludedOn := some 19870605 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C94Da21337
