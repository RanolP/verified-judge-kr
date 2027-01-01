import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 서울고등법원 1986-12-05 선고 86나2563 (경락대금청구사건)

원문: precedent-kr `민사/하급심/서울고등법원_1986-12-05_86나2563.md` (sha256 `a33a7e4419379c62…`).
문장 대장: `docs/sale573/ledger/86나2563.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C86Na2563

namespace I1

/-!
## 쟁점 86나2563-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s11] 원문: "위 제척기간의 적용이 없다 할 것이므로 피고들의 위 항변은 더 나아가 살펴볼 필요없이 이유없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "경락인인 원고가 위 경락허가 결정에 의한 소유권취득으로써 가처분권리자인 소외 3에게 대항할 수 없어 그 소유권을 상실하게 되자" -/
  f1 : w.basis = some .wholeRight

theorem holding (w : World) (hf : Findings w) : ¬ Lapsed w := by
  exact not_lapsed_of_noPeriod w (Or.inl hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .wholeRight }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C86Na2563
