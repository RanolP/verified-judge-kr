import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 수원가정법원 안산지원 2021-02-18 선고 2019드단38704 (친생자관계부존재확인)

원문: precedent-kr `가사/하급심/수원가정법원 안산지원_2021-02-18_2019드단38704.md` (sha256 `0683eca27a1a41e8…`).
문장 대장: `docs/parent847/ledger/2019드단38704.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2019DeuDan38704

namespace I1

/-!
## 쟁점 2019드단38704-1 — hold-out(사후 검증)

법원의 결론: 친생부인의 소를 거치지 않고 다툴 수 있다
[s38] 원문: "원고 2의 망인에 대한 친생추정은 번복되었다"

**미증명** (vocab_gap): 법원이 인정한 생활 모습은 "최소한 원고 2가 태어날 무렵 동거하지 아니하였다"(s38)뿐이다. 사실상 이혼했다거나 왕래가 없었다는 인정이 없고, World의 living에는 왕래 여부를 모르는 비동거를 담는 값이 없다. apartNoContact나 deFactoDivorced로 옮기면 구절보다 더 말하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "소외인은 1998. 5. 18. 다시 망인과 혼인신고를 마쳤다" -/
  f1 : w.marriedOn = some 19980518
  /-- [s17] 원문: "망인은 소외인과의 혼인 기간 중 태어난 원고 2" -/
  f2 : w.marriedAtBirth = true
  /-- [s21] 원문: "소외인이 원고 2를 낳은" -/
  f3 : w.bornByWife = true ∧ w.plaintiff = some .child
  /-- [s20] 원문: "망인은 2005. 3. 4. 사망하였는데" -/
  f4 : w.parentAlive = some false ∧ w.eventOn = some 20050304
  /-- [s35] 원문: "유전자검사에 의하면, 원고들과 망인 사이에는 친생자관계가 존재하지 아니함이 분명하다" -/
  f5 : w.geneticallyUnrelated = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    marriedOn := some 19980518
    marriedAtBirth := true
    bornByWife := true
    plaintiff := some .child
    parentAlive := some false
    eventOn := some 20050304
    geneticallyUnrelated := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2019DeuDan38704
