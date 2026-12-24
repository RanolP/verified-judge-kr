import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2025-02-13 선고 2023두46777 (각하재결취소청구)

원문: precedent-kr `세무/대법원/대법원_2025-02-13_2023두46777.md` (sha256 `fb8df84e8d5cc58f…`).
문장 대장: `docs/adm19/ledger/2023두46777.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2023Du46777

namespace I1

/-!
## 쟁점 2023두46777-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s32] 원문: "이 사건 재결에는 원처분에 없는 고유한 하자가 있다고 볼 여지가 있다"

**미증명** (court_undetermined): 재결 고유의 하자가 있다고 "볼 여지"만 말하고 심리하라며 파기환송했다(s31-s33, s37). 옛 값 lawful은 법리 방향을 결론으로 적은 것이다. 빠진 판단: 과세예고통지 생략이 정당화되는 특별한 사정과 처분의 무효 여부.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "이 사건 재결" -/
  f1 : w.act = some .ruling

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.ownDefect → Reviewable w := by
  exact fun h => .ruling hf.f1 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ruling }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C2023Du46777
