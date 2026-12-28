import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2001-06-29 선고 99후1331 (등록무효(의))

원문: precedent-kr `특허/대법원/대법원_2001-06-29_99후1331.md` (sha256 `63bf03bd533b95b1…`).
문장 대장: `docs/design33/ledger/99후1331.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C99Hu1331

namespace I1

/-!
## 쟁점 99후1331-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "위와 같은 합의만으로는 이 사건 무효심판을 유지할 이해관계가 소멸하였다고 단정할 수 없다"

**미증명** (court_undetermined): 대법원은 이 합의만으로는 이해관계가 없어졌다고 단정할 수 없다고 하고 심리 미진도 들어 파기환송했다. 이해관계가 있다는 최종 판단은 하지 않았다. 또 이 합의가 무효심판을 다투지 않기로 한 것인지(noContestPact)가 바로 다툰 점이라, 아니라는 판단을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 등록의장권을 침해하고 있다는 이유로 원고를 서울 중부경찰서에 고소하였는데" -/
  f1 : w.rightAsserted = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Interested w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rightAsserted := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C99Hu1331
