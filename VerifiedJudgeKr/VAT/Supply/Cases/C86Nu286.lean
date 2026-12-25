import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1986-07-08 선고 86누286 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-07-08_86누286.md` (sha256 `81f17cafac68c7dd…`).
문장 대장: `docs/vat6/ledger/86누286.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C86Nu286

namespace I1

/-!
## 쟁점 86누286-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s10] 원문: "재화의 공급으로 볼 수 없는 광고선전용 재화의 무상배포행위"

**미증명** (rule_gap): 광고선전용 재화의 무상배포가 사업상 증여가 아니라는 근거를 판결이 따로 말하지 않는다. 광고선전물을 빼는 조문이 규칙에 없고, 제조사에서 무상으로 받았다는 사실만으로 매입세액 불공제를 적을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "아트륨장판지" -/
  f1 : w.object = some .movable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C86Nu286
