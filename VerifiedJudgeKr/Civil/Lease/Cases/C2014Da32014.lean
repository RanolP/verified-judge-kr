import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2017-01-12 선고 2014다32014 (청구이의)

원문: precedent-kr `민사/대법원/대법원_2017-01-12_2014다32014.md` (sha256 `c41668cdff2b5d86…`).
원심: 부산지방법원 2014-04-30 선고 2013나18469, precedent-kr `민사/하급심/부산지방법원_2014-04-30_2013나18469.md` (sha256 `f79309fef3014aae…`).
문장 대장: `docs/lease3/ledger/2014다32014.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2014Da32014

namespace I1

/-!
## 쟁점 2014다32014-1 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s15] 원문: "피고가 행사하지 못한 우선변제권의 한도 내에서는 원고에 대한 면책결정의 효력이 미치지 않고"

이 판결이 스스로 세운 법리로 증명함: rehab_discharge_limit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "주택임차인인 피고의 임대차보증금반환채권에 관하여 임대인인 원고" -/
  f1 : w.leased = true
  /-- [s15] 원문: "주택임차인인 피고" -/
  f2 : w.premises = .dwelling
  /-- [원심 부산지방법원 2014-04-30 선고 2013나18469 · a15] 원문: "이 사건 주택’이라고 한다) 중 2층 전부를 임차하여 거주하였다"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실 등으로 인정한 기초사실이다. 대법원은 우선변제권의 한도에서 면책의 효력이 미치지 않는다는 법리만 판단했고 이 사실을 파기하지 않았다. -/
  f3 : ∃ x : Nat, w.delivered = some x
  /-- [원심 부산지방법원 2014-04-30 선고 2013나18469 · a16] 원문: "피고는 2002. 7. 31. 이 사건 주택으로 전입신고를 하고"
  상급심에서 파기·배척되지 않음: 위와 같은 기초사실. 다투어지지 않았다. -/
  f4 : w.registered = some 20020731
  /-- [원심 부산지방법원 2014-04-30 선고 2013나18469 · a16] 원문: "임대차계약서에 확정일자를 받았으며"
  상급심에서 파기·배척되지 않음: 위와 같은 기초사실. 다투어지지 않았다. -/
  f5 : ∃ f : Nat, w.fixedDate = some f
  /-- [원심 부산지방법원 2014-04-30 선고 2013나18469 · a18] 원문: "원고는 2005. 10. 20. 부산지방법원 2005개회45866호로 개인회생신청을 하였고"
  상급심에서 파기·배척되지 않음: 위와 같은 기초사실. 다투어지지 않았다. -/
  f6 : w.rehabFiled = some 20051020
  /-- [원심 부산지방법원 2014-04-30 선고 2013나18469 · a19] 원문: "2012. 6. 25. 면책결정을 받아 2012. 7. 10. 위 면책결정이 확정되었다"
  상급심에서 파기·배척되지 않음: 위와 같은 기초사실. 다투어지지 않았다. -/
  f7 : w.dischargedOn = some 20120710
  /-- [원심 부산지방법원 2014-04-30 선고 2013나18469 · a21] 원문: "위 근저당권에 기한 임의경매가 실행되지 않아서 임차권자인 피고는 위 개인회생절차에서는 변제를 전혀 받지 못하였다"
  상급심에서 파기·배척되지 않음: 위와 같은 기초사실. 다투어지지 않았다. 대법원도 "피고가 행사하지 못한 우선변제권"(s15)이라고 했다. -/
  f8 : w.notRealized = true

theorem holding (w : World) (hf : Findings w) : RehabSurvive w := by
  obtain ⟨x, hx⟩ := hf.f3
  obtain ⟨f, hff⟩ := hf.f5
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, ⟨max x 20020731, x, 20020731, hx, hf.f4, Nat.le_max_left _ _, Nat.le_max_right _ _⟩, ⟨f, hff⟩, hf.f8, ⟨20120710, hf.f7⟩, 20051020, hf.f6, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 55000000
    delivered := some 20020731
    registered := some 20020731
    fixedDate := some 20020731
    rehabFiled := some 20051020
    dischargedOn := some 20120710
    notRealized := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2014Da32014
