import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2011-04-20 선고 2011마3 (채권 압류및 전부 명령)

원문: precedent-kr `민사/대법원/대법원_2011-04-20_2011마3.md` (sha256 `5bb8144e3ba1a4c9…`).
문장 대장: `docs/seiz246/ledger/2011마3.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2011Ma3

namespace I1

/-!
## 쟁점 2011마3-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s18] 원문: "위 개인회생절차의 채권자목록에 기재된 개인회생채권에 해당하는지 여부 등에 대한 심리가 필요하다고 인정된다"

**미증명** (court_undetermined): 정지의 요건인 "집행채권이 채권자목록에 기재된 개인회생채권인지"를 심리하라며 파기환송했고, 정지·취소해야 하는지의 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "제1심법원의 사법보좌관은 2010. 10. 6. 위 신청을 인용하였는데" -/
  f1 : w.ordered = some 20101006
  /-- [s17] 원문: "재항고인은 위 항고기각 결정에 대하여 재항고를 제기하는 한편" -/
  f2 : w.final = some false
  /-- [s17] 원문: "이 사건 채권압류 및 전부명령을 신청하였고, 제1심법원의 사법보좌관은 2010. 10. 6. 위 신청을 인용하였는데" -/
  f3 : w.order = some .transfer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ordered := some 20101006
    final := some false
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2011Ma3
