import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2009-05-14 선고 2009다2545 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2009-05-14_2009다2545.md` (sha256 `46526e94250be372…`).
문장 대장: `docs/tort766/ledger/2009다2545.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2009Da2545

namespace I1

/-!
## 쟁점 2009다2545-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s46] 원문: "판단한 것은 정당한 것으로 받아들일 수 있고"

**미증명** (no_facts): 판결문에 원고가 피고 1 주식회사를 상대로 권리를 행사한 날(소 제기일)을 말하는 구절이 없다. 안 날이 2003. 8.경 이후라는 판단만 있어 그로부터 3년 안에 행사했는지를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s46] 원문: "불법행위의 요건사실에 대하여 현실적이고도 구체적으로 인식하여 손해배상청구가 사실상 가능하게 되었다" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s46] 원문: "패소로 확정된 2003. 8.경에야 불법행위의 요건사실에 대하여 현실적이고도 구체적으로 인식하여" -/
  a1 : ∀ k, w.knewOn k → 20030801 ≤ k

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 20030801 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl⟩, ⟨fun k (h : k = 20030801) => Nat.le_of_eq h.symm⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2009Da2545
