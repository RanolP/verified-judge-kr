import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2013-04-12 선고 2013마408 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_2013-04-12_2013마408.md` (sha256 `d4cf77bc791284f8…`).
문장 대장: `docs/seiz246/ledger/2013마408.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2013Ma408

namespace I1

/-!
## 쟁점 2013마408-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s10] 원문: "개인회생절차의 채권자목록에 기재된 개인회생채권에 해당하는지 여부 등에 대한 심리가 필요하다고 인정된다"

**미증명** (court_undetermined): 정지의 요건인 "집행채권이 채권자목록에 기재된 개인회생채권인지"를 심리하라며 파기환송했고, 정지·취소해야 하는지의 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "제1심법원의 사법보좌관은 2013. 1. 8. 위 신청을 인용하였는데" -/
  f1 : w.ordered = some 20130108
  /-- [s9] 원문: "개인회생절차가 개시되었음을 이유로 하여 위 항고기각 결정에 대하여 재항고를 제기한 사실" -/
  f2 : w.final = some false
  /-- [s9] 원문: "2013. 3. 11. 10:00 개인회생절차개시 결정을 받은 사실" -/
  f3 : w.ground = some .rehabOpened
  /-- [s9] 원문: "이 사건 채권압류 및 전부명령을 신청하였고, 제1심법원의 사법보좌관은 2013. 1. 8. 위 신청을 인용하였는데" -/
  f4 : w.order = some .transfer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ordered := some 20130108
    final := some false
    ground := some .rehabOpened
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2013Ma408
