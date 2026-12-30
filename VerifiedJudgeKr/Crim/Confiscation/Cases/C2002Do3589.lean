import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2002-09-24 선고 2002도3589 (상습사기)

원문: precedent-kr `형사/대법원/대법원_2002-09-24_2002도3589.md` (sha256 `31fc4099e126f992…`).
문장 대장: `docs/confisc48/ledger/2002도3589.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2002Do3589

namespace I1

/-!
## 쟁점 2002도3589-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s8] 원문: "상습사기의 범행에 제공된 물건이라고 본 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 쟁점은 피해자에게 보여 준 수표가 범행에 제공된 물건인가이다. 피고인 쪽은 수표의 용도를 다투었고, 유인 수단으로 사용했다는 구절은 그 다툼에 대한 판단이어서 link로 받으면 순환이다. 수표를 건네고 지갑에 넣어 둔 채 도박했다는 사실만으로 실행행위에 사용했다고 적으면 구절보다 더 말하게 된다. 수표가 누구 소유인지 말하는 구절도 없다. 또 형법 제48조로 하는 몰수에는 ¬ SpecialExcludes(특별법이 그 재산을 달리 정하지 않았다)도 있어야 하는데, 특별법과의 관계를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "형법 제48조 제1항 제1호 소정의 '범행에 제공된 물건'이라고 보고 이를 피고인 및 공동피고인 1 등으로부터 몰수한 제1심판결을 유지하였다" -/
  f1 : w.basis = .code48
  /-- [s7] 원문: "2001. 3. 9.경부터 같은 해 6. 29.경까지" -/
  f2 : w.crimeDate = some 20010629
  /-- [s7] 원문: "8,000만 원권 자기앞수표 1장(증 제4호" -/
  f3 : w.asset = some .tangible
  /-- [s8] 원문: "원심의 위 사실인정 및 그에 기초하여 이 사건 수표는 피해자로 하여금 도박에 참여하도록 적극적으로 유인하는 수단으로 사용된 것으로서 피고인 및 공동피고인 1의 상습사기의 범행에 제공된 물건이라고 본 판단은 정당한 것으로 수긍이 가고" -/
  f4 : w.crimeFact = some .convicted
  /-- [s7] 원문: "피고인들로부터 압수한 8,000만 원권 자기앞수표 1장" -/
  f5 : w.state = some .present

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    crimeDate := some 20010629
    asset := some .tangible
    crimeFact := some .convicted
    state := some .present }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2002Do3589
