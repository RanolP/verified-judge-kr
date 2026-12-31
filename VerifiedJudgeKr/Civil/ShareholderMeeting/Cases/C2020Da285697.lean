import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2024-10-08 선고 2020다285697 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2024-10-08_2020다285697.md` (sha256 `a3a1146548d3d242…`).
문장 대장: `docs/shmeet376/ledger/2020다285697.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2020Da285697

namespace I1

/-!
## 쟁점 2020다285697-1 — 검증용(사후 검증)

법원의 결론: 제385조 제1항 단서의 손해배상 책임이 없다
[s21] 원문: "상법 제385조 제1항 단서에 따른 손해배상을 청구할 수 없다"

**미증명** (rule_gap): 임기가 정해졌는지가 다툰 점이다. 정관은 상임이사를 뺀 지위의 임기만 정했고 총회의 결의도 없었다는 사실(s13·s14)은 있으나, 겸직한 대표이사의 임기를 상임이사의 임기로 볼 수 없다는 것은 이 사건에 대한 적용 문장(s20)에만 있고 일반 법리로 말한 판결을 찾지 못했다. 법원의 결론("임기를 정하지 않았다")을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고의 2019. 1. 24. 자 주주총회의 결의를 통하여 피고의 상임이사 및 대표이사직에서 해임되었다" -/
  f2 : w.removedByMeeting = some true
  /-- [s15] 원문: "피고의 상임이사 및 대표이사직에서 해임되었다" -/
  f3 : w.removedFrom = some .board

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    removedByMeeting := some true
    removedFrom := some .board }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2020Da285697
