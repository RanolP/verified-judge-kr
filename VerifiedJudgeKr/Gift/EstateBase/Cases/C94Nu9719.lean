import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1995-03-14 선고 94누9719 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-03-14_94누9719.md` (sha256 `8fa9b1e565dc0b24…`).
문장 대장: `docs/inh13/ledger/94누9719.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C94Nu9719

namespace I1

/-!
## 쟁점 94누9719-1 — hold-out(사후 검증)

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s8] 원문: "피고가 판시 부동산의 매각으로 인한 잔금 상당액을 상속재산가액에 포함시킨 것은 위법하다고 본 것은 정당하고"

**미증명** (no_facts): 판결문에 그 부동산의 매매계약일이나, 매각일자가 상속개시일 전 2년 이내가 아니라고 직접 말하는 구절이 없다. s7은 일반 법리이고 s8은 '같은 취지에서' 원심이 위법하다고 본 것이 정당하다고 하면서 '2년 이내에 수령한 매각대금 부분에 한하여는 산입되어야 한다는 논지'를 배척해, 기간 밖이라는 것은 문맥에서 읽힌다. 이를 actTiming = .before 2 전제로 적으면 ¬ Presumed w가 나오지만 직접 말한 구절이 아니어서 넣지 않았다. 처분금액도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s11] 원문: "그 남편이 1991.4.16. 사망함으로써" -/
  f2 : w.death = some 19910416
  /-- [s8] 원문: "판시 부동산의 매각" -/
  f3 : w.source = .disposal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Old1 w := by
  simp [Old1, verIn, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    death := some 19910416 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C94Nu9719
