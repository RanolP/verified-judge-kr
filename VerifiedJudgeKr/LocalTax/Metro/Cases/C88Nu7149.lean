import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1989-06-27 선고 88누7149 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-06-27_88누7149.md` (sha256 `efac43e1e98629ad…`).
문장 대장: `docs/metro13/ledger/88누7149.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C88Nu7149

namespace I1

/-!
## 쟁점 88누7149-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s19] 원문: "원고의 이 사건 공장취득을 공장의 승계취득으로 볼 수 없는 이상 그 후 업종변경은 중과세대상 제외례에 해당하지 않으므로 논지는 이유없다"

이 판결이 스스로 세운 법리로 증명함: line_change_takeover
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s12] 원문: "취득세 및 등록세의 중과세대상인 공장의 신설 또는 증설" -/
  f4 : w.basis = .factory
  /-- [s8] 원문: "원고가 1982.3.8. 기계시설을 제외한 위 공장대지 및 건물만을 경락취득한 사실" -/
  f5 : w.acqDate = some 19820308
  /-- [s8] 원문: "섬유제조공장으로 사용하다가 1981.1.25. 폐업한 후 임의경매에 붙여지자 원고가 1982.3.8. 기계시설을 제외한 위 공장대지 및 건물만을 경락취득한 사실" -/
  f6 : w.factoryOrigin = some .part

theorem holding (w : World) (hf : Findings w) : ¬ FactoryExclusion w := by
  rintro ((h | h) | ⟨_, h | h | h⟩) <;> simp [hf.f6] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .factory
    acqDate := some 19820308
    factoryOrigin := some .part }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C88Nu7149
