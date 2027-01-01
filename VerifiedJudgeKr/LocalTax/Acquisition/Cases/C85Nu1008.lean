import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1986-03-25 선고 85누1008 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-03-25_85누1008.md` (sha256 `8d650a87b1dcb6aa…`).
문장 대장: `docs/acq7/ledger/85누1008.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C85Nu1008

namespace I1

/-!
## 쟁점 85누1008-1 — hold-out(사후 검증)

법원의 결론: 성립하지 않는다
[s9] 원문: "취득에 해당하지 않는다고 봄이 상당하다"

이 판결이 스스로 세운 법리로 증명함: rescission_reverts, restore
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 부동산을 소외 1에게" -/
  f1 : w.subject = .property
  /-- [s8] 원문: "합의해제에 따른 원상회복을 하면서 선이행된 소유권이전등기를 말소하지 않고, 1983.8.23에 원고가 이 사건 부동산을 위 소외 1로부터 매수한 것처럼 관계문서를 만들어 1984.9.1에 소유권이전등기를 마친 사실" -/
  f2 : w.cause = .rescissionRestore

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → ¬ Liable w := by
  intro hs
  simp [Liable, PropertyLiable, Acquired, ByTitle, hf.f1, hf.f2, hs]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .rescissionRestore
    registeredOwn := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C85Nu1008
