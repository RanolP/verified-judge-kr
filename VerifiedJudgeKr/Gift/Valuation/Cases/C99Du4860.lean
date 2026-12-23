import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2001-10-30 선고 99두4860 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-10-30_99두4860.md` (sha256 `2b8dfa2fced4a052…`).
문장 대장: `docs/inh60/ledger/99두4860.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C99Du4860

namespace I1

/-!
## 쟁점 99두4860-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "같은 취지의 원심판결은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 헌법 위반, 시가주의원칙 위반, 모법 위반 등의 위법이 없다"

**미증명** (rule_gap): 쟁점은 구 상속세법 제9조 제4항 제1호, 구 시행령 제5조의2 제3호(근저당권이 설정된 재산을 근저당권 설정 시의 감정가액으로 평가하는 특례, 현행 법 제66조)다. 규칙은 이 특례를 옮기지 않았고, World의 평가방법(market·supplementary)으로는 이 특례에 따른 평가를 나타낼 수 없다. 법원이 판단한 것은 그 규정의 효력(위헌·위임한계 일탈이 아님, s8), 구 상속세기본통칙을 유추적용하지 않는다는 것(s11), 감정인이 지가공시및토지등의평가에관한법률에 의한 감정평가업자라는 원심 사실인정의 수긍(s15)이어서 규칙의 어느 요건에도 대응하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1994. 12. 22. 법률 제4805호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s20] 원문: "이 사건 상속개시일 당시" -/
  f2 : w.cause = .inheritance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99두4860-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s21] 원문: "이 사건 근저당 부동산의 상속재산평가를 근저당권설정을 위한 각 감정가액에 의하여야 한다는 결론은 정당하고"

**미증명** (rule_gap): 쟁점은 구 상속세법 제9조 제4항 제1호, 구 시행령 제5조의2 제3호(근저당권이 설정된 재산을 근저당권 설정 시의 감정가액으로 평가하는 특례, 현행 법 제66조)다. 규칙은 이 특례를 옮기지 않았고, World의 평가방법(market·supplementary)으로는 이 특례에 따른 평가를 나타낼 수 없다. 법원의 판단(s20: 근저당 설정 시의 각 감정가액이 상속개시일 당시의 시가보다 크게 평가되었다고 볼 수 없으므로 보충적 평가방법에 의한 가액보다 큰 감정가액에 의한다)은 특례의 요건에 관한 것이고, Lawful w의 요건(시가로 평가했으면 그 가액이 시가일 것, 보충적 평가이면 시가 산정이 어려울 것)과는 다르다. 근저당 설정 시 감정가액(s17: 1993. 9. 14. 자 446,218,400원에서 망인 소유가 아닌 토지 가액을 뺀 436,768,400원)은 시가 후보가 아니라 특례의 평가액이어서 w.used·w.evidence로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1994. 12. 22. 법률 제4805호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s20] 원문: "이 사건 상속개시일 당시" -/
  f2 : w.cause = .inheritance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 99두4860-3 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s29] 원문: "원심은 위 감정가액이 시가에 해당하는지 여부에 관하여 판단을 하지 않은 채 바로 보충적 평가방법에 의하여 상속재산가액을 산정하여야 한다고 판단함으로써 이 사건 각 도로의 상속재산가액의 평가방법에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 피고가 소급감정가액을 시가로 보아 처분했으므로 원심이 먼저 그 감정가액이 시가에 해당하는지 판단했어야 한다고만 하고 파기환송했다(s28, s29). 감정가액이 시가인지(객관적 교환가치를 적정하게 반영하는지, w.sound)에 관한 판단을 스스로 내리지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1994. 12. 22. 법률 제4805호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s28] 원문: "상속개시 당시의 시가를 소급하여 감정" -/
  f2 : w.cause = .inheritance
  /-- [s25] 원문: "이 사건 각 도로'라 한다)는 비록 그 지목이 도로로 되어 있다" -/
  f3 : w.asset = .land
  /-- [s28] 원문: "그 감정가액에 따라 위 (주소 6 생략) 도로는 4,228,200원, (주소 7 생략) 도로는 571,300원을 시가로 보고서 그에 따라 1998. 8. 5. 이 사건 처분을 한 점이 인정되고" -/
  f4 : w.method = .market
  /-- [s28] 원문: "피고는 이 사건 소송 계속중 동아감정평가법인에 이 사건 각 도로 등의 상속개시 당시의 시가를 소급하여 감정한 다음 그 감정가액에 따라 위 (주소 6 생략) 도로는 4,228,200원" -/
  f5 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some w.baseDate ∧ e.amount = 4228200
  /-- [s28] 원문: "그에 따라 1998. 8. 5. 이 사건 처분을 한 점" -/
  f6 : w.assessedOn = some 19980805

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    asset := .land
    method := .market
    assessedOn := some 19980805
    used := [{ kind := .appraisal, amount := 4228200, date := none, own := true, asOf := some 20000101 }] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩, rfl⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.Valuation.Cases.C99Du4860
