import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1994-06-14 선고 93누24209 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1994-06-14_93누24209.md` (sha256 `495eb2eb699dc31f…`).
문장 대장: `docs/devcharge5/ledger/93누24209.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C93Nu24209

namespace I1

/-!
## 쟁점 93누24209-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 원심)이 삼은 부과 종료 시점이 옳다
[s10] 원문: "이때를 개발사업완료시점으로 보아야 한다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "1993.6.11. 법률 제4563호로 개정되기 전의 것" -/
  f1 : w.oldActApplied = some true
  /-- [s10] 원문: "공동주택의 분양이 완료되었으므로 이때를 개발사업완료시점으로 보아야 한다고 판단한 것" -/
  f2 : w.assumedEnd = some .sale
  /-- [s10] 원문: "공동주택의 분양이 완료되었으므로" -/
  f3 : w.buyer = some .outsiders
  /-- [s10] 원문: "준공검사를 받기 전인 1990.10.25.에 공동주택의 분양이 완료되었으므로" -/
  f4 : w.saleEarlier = some true
  /-- [s10] 원문: "공동주택의 분양이 완료되었으므로" -/
  f5 : w.works = some .landAndBuilding

theorem holding (w : World) (hf : Findings w) : EndSupported w := by
  exact ⟨.sale, hf.f2, hf.f3, hf.f4, Or.inl ⟨Or.inl hf.f1, hf.f5⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    oldActApplied := some true
    assumedEnd := some .sale
    buyer := some .outsiders
    saleEarlier := some true
    works := some .landAndBuilding }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C93Nu24209
