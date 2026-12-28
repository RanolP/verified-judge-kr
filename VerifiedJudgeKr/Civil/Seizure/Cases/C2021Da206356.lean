import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2024-02-08 선고 2021다206356 (예금)

원문: precedent-kr `민사/대법원/대법원_2024-02-08_2021다206356.md` (sha256 `2ba8127928f95276…`).
문장 대장: `docs/seiz246/ledger/2021다206356.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2021Da206356

namespace I1

/-!
## 쟁점 2021다206356-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s27] 원문: "이 사건 계좌에 남아있는 예금이 압류금지채권에 해당하는지 여부를 알기 어렵다"

**미증명** (court_undetermined): 대법원은 압류금지채권에 해당한다는 사실의 증명책임이 예금주에게 있다고 하면서, 다른 계좌의 입출금 내역이 없어 해당 여부를 알기 어렵다고 보고 심리 미진으로 파기환송했다. 개인별 잔액의 합계도 신청일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 계좌에는 1,556,799원이 남아 있었다" -/
  f1 : w.kind = some .deposit
  /-- [s9] 원문: "2012. 9. 19. 원고의 피고에 대한 현재 및 장래 예금채권 중 1,800,000원에 관하여 채권압류 및 추심명령" -/
  f2 : w.ordered = some 20120919
  /-- [s9] 원문: "현재 및 장래 예금채권 중 1,800,000원에 관하여" -/
  f3 : w.seized = some 1800000
  /-- [s9] 원문: "채권압류 및 추심명령" -/
  f4 : w.order = some .collect

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .collect
    kind := some .deposit
    ordered := some 20120919
    seized := some 1800000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2021Da206356
