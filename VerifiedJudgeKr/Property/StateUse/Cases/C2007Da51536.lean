import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2007-12-13 선고 2007다51536 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2007-12-13_2007다51536.md` (sha256 `e50233174c0d3ba1…`).
문장 대장: `docs/stateprop72/ledger/2007다51536.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2007Da51536

namespace I1

/-!
## 쟁점 2007다51536-1 — 보정용

법원의 결론: 변상금 부과 대상이 아니다(부과처분이 위법하거나 당연무효라고 한 판결은 그것까지 목표로 한다)
[s10] 원문: "원고에게 이를 점유할 권원이 있음에도 불구하고 변상금을 부과하였다면, 위에서 본 법리에 비추어 위 구 지방재정법 조항이 일부 개정된 바 있다는 점을 고려하더라도 그 하자가 명백하다고 보지 않을 수 없다"

이 판결이 스스로 세운 법리로 증명함: justified_levy_void, justified_status, project_acquirer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "2003. 6. 21. 서초구청장으로부터 구 주택건설촉진법 제33조 제1항에 의한 사업계획승인을 받았고, 이로 인하여 원고는 구 주택건설촉진법 제33조 제4항 제3호에 따라 이 사건 도로부지에 대한 점용허가를 얻은 것으로 간주되게 된 점, 위 사업계획승인조건에 의하면 원고는 위 사업계획승인 당시 서초구청장과 사이에 원고가 이 사건 도로부지를 용도폐지받아 취득하기로 하는 협의가 이루어진 것으로 보이는데" -/
  f1 : w.ground = some .permitDeemed
  /-- [s11] 원문: "구 지방재정법 제87조 제1항" -/
  f2 : w.regime = .localGov
  /-- [s9] 원문: "2003. 6. 21. 서초구청장으로부터 구 주택건설촉진법 제33조 제1항에 의한 사업계획승인을 받았고, 이로 인하여 원고는 구 주택건설촉진법 제33조 제4항 제3호에 따라 이 사건 도로부지에 대한 점용허가를 얻은 것으로 간주되게 된 점" -/
  f3 : w.deemedOn = some 20030621
  /-- [s9] 원문: "위 사업계획승인에 의해 원고가 취득한 위 도로부지 부분의 토지에 관한 점유권원이 그 용도폐지로 인하여 지목이 변경되었다는 사정만으로" -/
  f4 : ∃ c, w.converted = some c ∧ 20030621 ≤ c
  /-- [s10] 원문: "이 사건 도로부지가 용도폐지된 후에도 원고에게 이를 점유할 권원이 있음에도 불구하고 변상금을 부과하였다면" -/
  f5 : ∃ c d, w.converted = some c ∧ w.useFrom = some d ∧ c ≤ d
  /-- [s7] 원문: "위 개정된 법률에 따라 이루어진 원고에 대한 변상금 부과처분(이하 ‘이 사건 변상금 부과처분’이라고 한다)" -/
  f6 : w.act = some .levySurcharge

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → LevyVoid w := by
  intro hs
  obtain ⟨c, hc, h1⟩ := hf.f4
  obtain ⟨c', d, hc', hd, h2⟩ := hf.f5
  rw [hc] at hc'
  cases hc'
  exact ⟨hf.f6, justified_of_deemed w hf.f1 hs hf.f3 hd (Nat.le_trans h1 h2)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .permitDeemed
    regime := .localGov
    deemedOn := some 20030621
    converted := some 20030901
    useFrom := some 20030901
    act := some .levySurcharge }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨20030901, rfl, by decide⟩, ⟨20030901, 20030901, rfl, rfl, by decide⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2007Da51536
