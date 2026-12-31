import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2012-02-09 선고 2010두18734 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2012-02-09_2010두18734.md` (sha256 `49f47c107e5a9b97…`).
문장 대장: `docs/devcharge5/ledger/2010두18734.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2010Du18734

namespace I1

/-!
## 쟁점 2010두18734-1 — 검증용(사후 검증)

법원의 결론: 실제 매입가액으로 산정하지 않는다(또는 다툰 단서의 취득이 아니다)
[s29] 원문: "이를 토지수용법령상의 규정에 의한 협의 또는 수용에 의하여 취득한 것이라고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: old_expropriation_procedure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 개발이익환수에 관한 법률(2008. 3. 14. 법률 제9045호로 개정되기 전의 것) 제10조 제3항 제4호" -/
  f1 : w.priceRegime = some .enumerated
  /-- [s31] 원문: "부과개시시점(2001. 7. 6.)" -/
  f2 : w.permitDate = some 20010706
  /-- [s28] 원문: "원고는 사업시행자로 지정되기 전인 2003. 9. 25. 원심판시 표 순번 1 기재 토지(이하 위 표 기재 각 토지를 지칭할 때에는 ‘1번 토지’ 등으로 특정하기로 한다)를 자신의 명의로 매수한 것을 비롯하여 2004. 1. 14.까지 1, 3, 5, 8번 토지를 매수하였고, 사업시행자로 지정된 후인 2004. 2. 23. 4번 토지를, 2004. 11. 16. 2번 토지를 각 매수한 사실, 6, 7번 토지에 대하여는 구 사업시행자의 수용재결신청에 따른 수용재결처분에 대해 위 토지의 소유자들이 불복하여 제기한 행정소송 중 원고가 2006. 12. 18.경 및 2007. 1. 15.경 토지소유자들과 합의 또는 화해한 뒤 6, 7번 토지의 소유권을 취득한 사실, 한편 원고는 2, 3, 4번 토지를 매수함에 있어 토지조서를 작성하거나 보상액 산정을 위한 감정평가를 실시하지는 않은 사실" -/
  f3 : w.plots = [{ asOperator := some false }, { asOperator := some false, landReport := some false, appraised := some false }, { asOperator := some true, landReport := some false, appraised := some false }]

theorem holding (w : World) (hf : Findings w) : NoStatutoryDeal w := by
  refine ⟨⟨20010706, hf.f2, by decide⟩, by simp [hf.f3], ?_⟩
  intro p hp
  simp [hf.f3] at hp
  rcases hp with rfl | rfl | rfl <;> simp

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priceRegime := some .enumerated
    permitDate := some 20010706
    plots := [{ asOperator := some false }, { asOperator := some false, landReport := some false, appraised := some false }, { asOperator := some true, landReport := some false, appraised := some false }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2010Du18734
