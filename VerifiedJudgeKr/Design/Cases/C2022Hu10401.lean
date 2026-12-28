import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2026-01-15 선고 2022후10401 (등록무효(디)[등록디자인이 무권리자 출원으로 등록된 디자인에 해당하여 무효인지 문제된 사건])

원문: precedent-kr `특허/대법원/대법원_2026-01-15_2022후10401.md` (sha256 `5f3904708678036d…`).
문장 대장: `docs/design33/ledger/2022후10401.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2022Hu10401

namespace I1

/-!
## 쟁점 2022후10401-1 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s33] 원문: "이 사건 등록디자인은 무권리자의 출원으로 등록된 디자인에 해당하여"

**미증명** (vocab_gap): 순환: 남의 디자인을 조금 바꾼 것이 창작인지(s29-s32)를 당사자가 다투었다. 규칙의 NotEntitled는 entitledFiler = some false와 같은 말이어서, 이 판단의 결론을 그대로 받아야만 선다. 변형이 흔한 정도이고 미감에 영향이 없으면 창작이 아니라는 법리(s10)를 담을 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "2019. 11. 12. 위와 같이 제작한 입체롤러와 동일한 원심 판시 이 사건 등록디자인()을 출원하여" -/
  f1 : w.filed = some 20191112

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20191112 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C2022Hu10401
