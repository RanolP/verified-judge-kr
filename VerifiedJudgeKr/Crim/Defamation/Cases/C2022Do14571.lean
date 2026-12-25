import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2024-01-04 선고 2022도14571 (모욕)

원문: precedent-kr `형사/대법원/대법원_2024-01-04_2022도14571.md` (sha256 `269e7a12cdfdbcde…`).
문장 대장: `docs/defamation/ledger/2022도14571.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2022Do14571

namespace I1

/-!
## 쟁점 2022도14571-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s34] 원문: "그럼에도 원심은 판시와 같은 이유만으로, 피고인의 카카오톡 메시지 발송행위가 공연성을 비롯한 모욕죄의 범죄구성요건을 충족한다고 단정하였는바, 이러한 원심의 판단에는 모욕죄에 관한 법리를 오해함으로써 판결에 영향을 미친 잘못이 있다."

**미증명** (vocab_gap): s26은 전파할 이유·가능성이 '객관적으로 증명되었다고 보기 어렵다', s30은 인식·용인을 '단정하기 어렵다', s31은 모욕에 '해당한다고 단정하기도 어렵다'는 증명의 부재다. `intent`·`insulting` 술어는 있으나 이 판단을 그 부정으로 옮기지 않고(rules_notes 3), s32의 사회상규 판단은 가정형이라 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "상대방에게만 이 사건 카카오톡 메시지를 전송하였는데" -/
  f1 : w.reach = some .few

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2022Do14571
