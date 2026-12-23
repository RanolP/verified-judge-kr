import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1991-11-12 선고 91누4348 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-11-12_91누4348.md` (sha256 `85ed027f344b9dec…`).
문장 대장: `docs/inh60/ledger/91누4348.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C91Nu4348

namespace I1

/-!
## 쟁점 91누4348-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "특정지역배율방법에 의하여 증여재산인 이 사건 토지의 가액을 평가하여 과세처분을 하였음은 적법하다고 판단한 것은 정당하고"

**미증명** (rule_gap): 쟁점은 구 상속세법 제9조 제2항의 '증여세부과 당시의 가액'이 어느 때의 가액인지다(신고기간 안에는 부과권을 행사할 수 없으므로 신고기간이 지난 다음 날인 1988. 10. 9.경이 기준이고, 그 전인 9. 21. 특정지역으로 고시되었으므로 배율방법 평가가 적법하다). 규칙은 구 상속세법 제9조 제2항(신고하지 않은 경우의 평가 기준시점)을 옮기지 않았고, World의 baseDate는 상속개시일·증여일뿐이다. 또 Lawful w에 필요한 '시가를 산정하기 어렵다'(HardToAssess w)와 '배율방법을 법령대로 적용했다'(w.suppApplied)를 말하는 구절이 없다(다투어진 것은 평가 기준시점뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1988.12.26. 법률 제4022호로 개정되기 전의 것) 제34조의5,제9조 제2항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "원고들은 1988.4.8. 이 사건 토지를 증여받고도" -/
  f2 : w.cause = .gift
  /-- [s9] 원문: "증여재산인 이 사건 토지" -/
  f3 : w.asset = .land
  /-- [s9] 원문: "피고가 같은 법시행령 제5조 제2항 제1호 소정의 특정지역배율방법에 의하여 증여재산인 이 사건 토지의 가액을 평가하여 과세처분을 하였음" -/
  f4 : w.method = .supplementary

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    asset := .land
    method := .supplementary }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C91Nu4348
