import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1999-07-23 선고 98후2689 (등록무효(의))

원문: precedent-kr `특허/대법원/대법원_1999-07-23_98후2689.md` (sha256 `30076568192f5f8b…`).
문장 대장: `docs/design33/ledger/98후2689.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C98Hu2689

namespace I1

/-!
## 쟁점 98후2689-1 — 보정용

법원의 결론: 소가 부적법하다
[s10] 원문: "이 사건 의장등록의 무효를 구하는 청구 부분을 부적법하다 하여 각하한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: direct_suit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 소 중 이 사건 의장등록의 무효를 구하는 청구 부분" -/
  f1 : w.directSuit = true

theorem holding (w : World) (hf : Findings w) : SuitInadmissible w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    directSuit := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98후2689-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "나머지 상고이유에 관하여 더 나아가 살펴볼 필요 없이 원심판결 중 이 사건 심결의 취소청구에 관한 부분을 파기하고"

**미증명** (court_undetermined): 대법원은 겉에서 보이지 않는 물품이라는 시각성 문제로 파기환송하고 신규성·창작성은 판단하지 않았다. 시각성은 이 영역의 규칙이 다루지 않는다.
-/

end I2

end VJK.Design.Cases.C98Hu2689
