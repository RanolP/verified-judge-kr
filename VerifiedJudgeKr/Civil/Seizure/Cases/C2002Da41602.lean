import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2002-11-13 선고 2002다41602 (임대차보증금)

원문: precedent-kr `민사/대법원/대법원_2002-11-13_2002다41602.md` (sha256 `70d9140b2d2af1a2…`).
문장 대장: `docs/seiz246/ledger/2002다41602.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2002Da41602

namespace I1

/-!
## 쟁점 2002다41602-1 — 보정용

법원의 결론: 압류·전부명령은 실체상 효력이 없다
[s11] 원문: "원고의 이 사건 임대차보증금 반환채권 중 35,431,217원에 관한 부분이 피고보조참가인에게 이전되었다고 본 것은 수긍할 수 없다"

이 판결이 스스로 세운 법리로 증명함: renounced_heir
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고로서는 적법한 기간 안에 소외 1의 채무에 대한 상속을 포기하였지만" -/
  f1 : w.renounced = some true
  /-- [s9] 원문: "2000. 10. 28. 서울지방법원 2000타기6130호로" -/
  f2 : w.ordered = some 20001028
  /-- [s9] 원문: "위 명령이 2000. 10. 31. 피고에게 송달되어" -/
  f3 : w.servedOn = some 20001031
  /-- [s9] 원문: "2000. 11. 16. 확정된 사실" -/
  f4 : w.final = some true
  /-- [s9] 원문: "원고의 피고에 대한 임대차보증금 반환채권 중 35,431,217원 부분에 대하여 위 가압류를 본압류로 전이" -/
  f5 : w.seized = some 35431217
  /-- [s9] 원문: "채권압류 및 전부명령을 받았는데" -/
  f6 : w.order = some .transfer
  /-- [s9] 원문: "2000. 6. 22. 위 법원으로부터 포기신고를 수리하는 심판을 받은 사실" -/
  f7 : w.renouncedOn = some 20000622

theorem holding (w : World) (hf : Findings w) : Ineffective w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f1, _, _, hf.f7, hf.f2, by decide⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    renounced := some true
    ordered := some 20001028
    servedOn := some 20001031
    final := some true
    seized := some 35431217
    renouncedOn := some 20000622 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2002Da41602
