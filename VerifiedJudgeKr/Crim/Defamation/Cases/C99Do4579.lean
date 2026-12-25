import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2000-02-11 선고 99도4579 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2000-02-11_99도4579.md` (sha256 `cb2b97aa90b71137…`).
문장 대장: `docs/defamation/ledger/99도4579.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C99Do4579

namespace I1

/-!
## 쟁점 99도4579-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s10] 원문: "그럼에도 불구하고 원심이 이 사건에 있어서 공연성의 요건이 충족되었다고 단정한 것은, 명예훼손죄에 있어서 공연성의 법리를 오해하고 채증법칙에 위배하여 공연성을 인정한 위법을 저질렀다고 할 것이고, 이러한 위법은 판결 결과에 영향을 미쳤음이 분명하므로, 이 점을 지적하는 상고이유의 주장은 이유 있다."

이 판결이 스스로 세운 법리로 증명함: publicity_spread
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "공소외인에게 사실 관계를 알리는 내용의 편지를 보내는 기회에 피해자에게 보내는 서신도 함께 동봉하였는바" -/
  f1 : w.reach = some .few

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "전파될 가능성이 있다고 볼 수는 없는 것이다" -/
  a1 : ¬ w.spreadLikely

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ G307Fact w ∧ ¬ G307False w := by
  simp [G307Fact, Base, Core, Public, Eligible, Justified, G307False, False_, hf.f1, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    spreadLikely := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C99Do4579
