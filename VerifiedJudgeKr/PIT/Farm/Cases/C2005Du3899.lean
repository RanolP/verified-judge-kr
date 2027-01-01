import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 2006-02-23 선고 2005두3899 (양도소득세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-02-23_2005두3899.md` (sha256 `4caeea0c1d9680ce…`).
원심: 대구고등법원 2005-03-25 선고 2004누2050, precedent-kr `세무/하급심/대구고등법원_2005-03-25_2004누2050.md` (sha256 `8115565d28c20513…`).
문장 대장: `docs/farm69/ledger/2005두3899.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C2005Du3899

namespace I1

/-!
## 쟁점 2005두3899-1 — 보정용

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s9] 원문: "같은 취지의 원심판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: provisional_date
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 조세특례제한법(2002. 12. 11. 법률 제6762호로 개정되기 전의 것) 제69조 제1항" -/
  f1 : w.basis = .stta69
  /-- [m1] 원문: "구 조세특례제한법 시행령(2002. 12. 30. 대통령령 제17829호로 개정되기 전의 것) 제66조 제2항 제2호" -/
  f2 : w.decreeBefore = some 17829
  /-- [원심 대구고등법원 2005-03-25 선고 2004누2050 · a15] 원문: "경산시장은 1998. 4. 13. 이 사건 주택지조성사업에 관한 환지계획 인가 및 환지예정지를 지정하여 같은 달 20. 이를 공고한 후 1999. 4. 30.에 이르러 환지계획변경을 인가하고"
  상급심에서 파기·배척되지 않음: 원심 인정사실(a11 다툼이 없거나 인정). 상고는 지정일의 법리만 다투었고 기각됨(s8, s11) -/
  f3 : w.replotActs = [.designated 19980413, .planAmended 19990430]
  /-- [원심 대구고등법원 2005-03-25 선고 2004누2050 · a13] 원문: "원고는 2002. 4. 10. 소외 서태숙 등 4인에게 이 사건 토지를 양도하고"
  상급심에서 파기·배척되지 않음: 원심 인정사실(a11) -/
  f4 : w.transferDate = some 20020410

theorem holding (w : World) (hf : Findings w) : ¬ w.designationSpecial → Excluded w := by
  intro hs
  refine Or.inr ⟨19980413, 20020410, Or.inr ⟨⟨by simp [hf.f3], ?_⟩, hs⟩, hf.f4, ?_⟩
  · intro e he
    simp [hf.f3] at he
    exact Nat.le_of_eq he.symm
  · have hb : w.basis = .stta69 := hf.f1
    simp only [hb]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .stta69
    decreeBefore := some 17829
    replotActs := [.designated 19980413, .planAmended 19990430]
    transferDate := some 20020410 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C2005Du3899
