import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1998-03-13 선고 97다47514 (전부금)

원문: precedent-kr `민사/대법원/대법원_1998-03-13_97다47514.md` (sha256 `5ef971cdf5454738…`).
문장 대장: `docs/seiz246/ledger/97다47514.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C97Da47514

namespace I1

/-!
## 쟁점 97다47514-1 — 검증용(사후 검증)

법원의 결론: 전부명령은 효력이 있다
[s10] 원문: "그 인정 사실에 기초한 원심의 위 판단은 그 표현에 일부 부적절한 점이 없지 아니하나 당원의 위 견해에 부합하는 것으로서 정당하며"

**미증명** (other): 순환: 다툰 점은 수용재결 전의 손실보상금 채권에 피전부적격이 있는지이고, hasBasis(발생의 기초·특정)와 expected(지급이 확실시됨)는 그에 대한 법원의 결론 구절에만 나온다. 사업인정 고시가 있으면 피전부적격이 있다는 이 판결의 법리는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "창원지방법원 1995. 7. 7. 자 95타기2017, 2018호 채권압류 및 전부명령에 기하여" -/
  f1 : w.ordered = some 19950707
  /-- [s9] 원문: "제3채무자인 피고에게 위 명령정본이 송달된 때인 1995. 7. 11." -/
  f2 : w.servedOn = some 19950711
  /-- [s9] 원문: "이 사건 전부명령의 확정에 의하여" -/
  f3 : w.final = some true
  /-- [s9] 원문: "그 후 중앙토지수용위원회에서 1996. 2. 13. 이 사건 토지수용보상금을 금 199,701,000원으로 재결한 사실" -/
  f4 : w.claim = some .prospective
  /-- [s9] 원문: "위 전부명령의 청구금액인 금 10,048,700원" -/
  f5 : w.seized = some 10048700
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.rectified = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ServedThird w ∧ Settled w ∧ (w.hasBasis = some true → w.expected → ClaimFit w) := by
  exact ⟨Or.inl ⟨19950711, by simp [serviceDate, hf.f6, hf.f2]⟩, Or.inl hf.f3, fun h e => Or.inr (Or.inr ⟨hf.f4, h, e⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ordered := some 19950707
    servedOn := some 19950711
    final := some true
    claim := some .prospective
    seized := some 10048700 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C97Da47514
