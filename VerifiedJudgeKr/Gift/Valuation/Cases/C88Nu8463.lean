import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1989-09-12 선고 88누8463 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-09-12_88누8463.md` (sha256 `6829cafdffca6308…`).
문장 대장: `docs/inh60/ledger/88누8463.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C88Nu8463

namespace I2

/-!
## 쟁점 88누8463-2 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s15] 원문: "위와 같은 원심판단은 정당하고 원심판결에 심리미진이나 채증법칙위반의 위법이 있다는 논지는 이유없다"

**미증명** (rule_gap): 법원은 '시가를 산정하기 어려워 보충적 평가방법을 택할 수밖에 없었다는 점의 입증책임은 과세관청에 있다'(s11~s14)는 법리 아래, 그 점을 인정할 증거가 없다는 이유로 처분을 취소한 원심을 수긍했다. 규칙은 증명책임을 담지 않고 요건의 성립만 말한다. ¬ Lawful w(보충적 평가)를 끌어내려면 ¬ HardToAssess w, 곧 매매실례가액이 MarketValue라는 것(sound, Stable)이 필요한데, 법원은 그 가액이 '당시의 시가라고 볼 여지가 있다'고만 했을 뿐 시가라고 판단하지 않았다. 이를 sound·stable로 옮기면 구절보다 넓다. '시가를 산정하기 어렵다고 인정할 증거가 없다'를 ¬ HardToAssess w 판단 전제로 받으면 결론(허용 목표)을 되풀이하는 것이어서 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s15] 원문: "소외 대아건설주식회사 주식의 증여의제당시" -/
  f2 : w.cause = .gift
  /-- [s15] 원문: "보충적 평가방법에 의하여 증여재산가액을 산정한 피고의 이 사건 부과처분" -/
  f3 : w.method = .supplementary
  /-- [s15] 원문: "원심거시증거에 의하면 위 회사주식의 매매실례가 있음이 인정되며" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    method := .supplementary
    evidence := [{ kind := .sale, amount := 0, date := none, own := true }] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C88Nu8463
