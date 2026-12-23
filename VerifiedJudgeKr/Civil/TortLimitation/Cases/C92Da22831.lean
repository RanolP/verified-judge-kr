import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1994-07-29 선고 92다22831 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1994-07-29_92다22831.md` (sha256 `c0c66933f44ed561…`).
문장 대장: `docs/tort766/ledger/92다22831.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C92Da22831

namespace I1

/-!
## 쟁점 92다22831-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s12] 원문: "피고의 소멸시효항변을 배척하였는바 기록과 위에서 본 법리에 비추어 보면 원심의 위와 같은 조치는 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 판결문에 소 제기일(권리행사일)을 말하는 구절이 없다. 안 날(1990. 2. 9.)에 관한 판단만 있어 ¬ ShortLapsed w에 필요한 w.claimDate를 옮길 수 없다. 청구의 근거를 말하는 인정사실 구절도 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고들은 이 사건 면직처분무효확인 판결이 확정된 때인 1990.2.9.에 손해를 알았다고 판단하여" -/
  a1 : w.knewOn 19900209

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19900209 }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C92Da22831
