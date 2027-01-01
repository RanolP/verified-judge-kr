import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1989-11-14 선고 89누5270 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-11-14_89누5270.md` (sha256 `5ae3e6b148a8ab64…`).
문장 대장: `docs/pit88/ledger/89누5270.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C89Nu5270

namespace I1

/-!
## 쟁점 89누5270-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s12] 원문: "양도소득세의 과세대상이 되는 자산의 유상양도라고 할 수 없으니 원고에게 유상양도행위가 있었음을 전제로 한 이 사건 부과처분은 위법하다고 판시한 조치에 수긍"

이 판결이 스스로 세운 법리로 증명함: trust_return
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고가 명의신탁받은 이 사건 부동산을 설시와 같이 환원한 것" -/
  f1 : w.form = some .trustReturn

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.2; simp [Onerous, hf.f1] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .trustReturn }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C89Nu5270
