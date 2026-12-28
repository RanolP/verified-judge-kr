import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1995-02-28 선고 94누7713 (특례보충역편입취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-02-28_94누7713.md` (sha256 `21748d5170ea9b90…`).
문장 대장: `docs/mil88/ledger/94누7713.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C94Nu7713

namespace I1

/-!
## 쟁점 94누7713-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "원심의 판단에는 특례보충역편입취소에 관한 법리를 오해한 위법이 있는 것이라고 하지 않을 수 없고"

**미증명** (rule_gap): 조문에 없는 사유라도 사정변경·중대한 공익상 필요가 있으면 취소할 수 있다며 파기환송했다. 정당한 사유 없는 지연인지와 공익의 비교는 평가라 전제로 받지 않았다. 환송 뒤 상고심(95누16066)은 허가를 받은 것으로 보아 지연이 아니라고 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1992.8.31. 자로 그 여행허가기간이 만료된 사실" -/
  f1 : w.permitUntil = some 19920831
  /-- [s8] 원문: "1993. 3. 5. 귀국하여" -/
  f2 : w.returnedOn = some 19930305

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    permitUntil := some 19920831
    returnedOn := some 19930305 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C94Nu7713
