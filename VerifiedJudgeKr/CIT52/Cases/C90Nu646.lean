import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1990-12-26 선고 90누646 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-12-26_90누646.md` (sha256 `0aa36c00c6114938…`).
문장 대장: `docs/cit52/ledger/90누646.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C90Nu646

namespace I1_2

/-!
## 쟁점 90누646-1-2 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s22] 원문: "원고가 원금을 기준으로 한 중개수수료를 신고한 것이 조세를 부당하게 감소하는 행위라거나 조세회피행위에 해당한다고 할 수도 없다"

**미증명** (no_facts): 법원은 이자를 포함한 액수를 기준으로 수수료를 받았다는 증거가 없고(증명책임은 피고) 그런 계산이 일반적 회계관행도 아니라는 이유로 부당한 조세 감소가 아니라고 했다. 경제적 합리성이 있다는 구절, 특수관계가 없다는 구절, 수수료의 시가나 실제 수수료액을 말하는 구절이 없어 ¬ Denied w의 어느 요건 탈락도 전제에서 끌어낼 수 없다. 결론 구절 자체를 합리성 판단으로 받으면 순환에 가까워 넣지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고는 위 각 차관계약을 중개하고" -/
  f1 : w.form = .lending

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .lending }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1_2

end VJK.CIT52.Cases.C90Nu646
