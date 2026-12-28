import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1992-05-12 선고 90다8855 (청산금반환)

원문: precedent-kr `민사/대법원/대법원_1992-05-12_90다8855.md` (sha256 `03170424cba8843e…`).
문장 대장: `docs/mort360/ledger/90다8855.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C90Da8855

namespace I1

/-!
## 쟁점 90다8855-1 — hold-out(사후 검증)

법원의 결론: 지연배상 1년분 제한을 주장할 수 없다
[s9] 원문: "채무자인 원고가 양도담보권자인 피고에 대하여 민법 제360조에 따른 피담보채권의 제한을 주장할 수는 없는 것이다"

이 판결이 스스로 세운 법리로 증명함: year_third
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고가 피고로부터 매수한 위 사업지구 46부럭 토지 1,964평 7홉(이하 46부럭 토지라고만 한다)의 잔대금 360,940,000원의 지급채무를 담보하기 위하여 이 사건 토지의 체비지대장상 소유명의를 피고에게 이전하고" -/
  f1 : w.party = some .debtorSettlor
  /-- [s9] 원문: "양도담보권자인 피고" -/
  f2 : w.kind = some .titleSecurity

theorem holding (w : World) (hf : Findings w) : ¬ YearCap w := by
  rintro ⟨_, p, hp, ht⟩
  rw [hf.f1] at hp
  cases hp
  exact ht

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .titleSecurity
    party := some .debtorSettlor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C90Da8855
