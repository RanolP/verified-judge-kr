import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2022-01-27 선고 2017두52719 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-01-27_2017두52719.md` (sha256 `51b2a655cd0879a8…`).
문장 대장: `docs/cit40/ledger/2017두52719.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2017Du52719

namespace I1

/-!
## 쟁점 2017두52719-1 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다
[s28] 원문: "피고의 상고이유 주장은 이유 있다"

이 판결이 스스로 세운 법리로 증명함: deferredRent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "해당 사업연도 익금에 추가로 산입하여" -/
  f1 : w.disp = true
  /-- [s8] 원문: "20년간 사용하면서 매년 토지 임대료를 지급" -/
  f2 : w.item = Item.lease
  /-- [s8] 원문: "건물을 신축하여 20년간 사용하면서 매년 토지 임대료를 지급하고 임대차기간 만료 후에는 원고에게 건물의 소유권을 무상으로 이전하기로 하는 내용의 임대차계약" -/
  f3 : w.groundLease = true
  /-- [s8] 원문: "20년간 사용" -/
  f4 : w.rentTermOverYear = true
  /-- [s13] 원문: "임대차기간 만료 시점의 이 사건 건물의 시가를 감정평가한 금액(이하 ‘이 사건 감정가액’이라 한다)을 전체 임대차기간으로 안분한 금액을 기준으로 법인세 과세표준을 재산정하여" -/
  f5 : w.rentIncluded = some .endValueProrated
  /-- [s13] 원문: "2008 사업연도 및 2009 사업연도 법인세를 감액경정·고지하였다" -/
  f6 : ∃ n, w.yName = some n ∧ 2008 ≤ n ∧ n ≤ 2009

theorem holding (w : World) (hf : Findings w) : UpheldX w := by
  exact Or.inl ⟨hf.f1, Or.inr (.deferredRent hf.f2 hf.f3 hf.f4 hf.f5 (by obtain ⟨n, h, h1, _⟩ := hf.f6; exact ⟨n, h, Nat.le_trans (by decide) h1⟩))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    item := .lease
    groundLease := true
    rentTermOverYear := true
    rentIncluded := some .endValueProrated
    yName := some 2008 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2017Du52719
