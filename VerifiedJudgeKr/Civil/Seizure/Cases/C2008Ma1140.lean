import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2008-11-13 선고 2008마1140 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_2008-11-13_2008마1140.md` (sha256 `821d70284fc6f451…`).
문장 대장: `docs/seiz246/ledger/2008마1140.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2008Ma1140

namespace I1

/-!
## 쟁점 2008마1140-1 — 검증용(사후 검증)

법원의 결론: 항고법원은 항고에 관한 재판을 정지해야 한다
[s7] 원문: "원심으로서는 재항고인으로 하여금 그 정본을 제출하도록 한 후 민사집행법 제229조 제8항에 의하여 항고에 관한 재판을 정지하여야 하고"

**미증명** (vocab_gap): 채무자가 낸 것은 강제집행정지결정의 사본이다("강제집행정지결정의 사본을 제출한 사실"). 법원은 제49조 제2호의 서류에 해당하는 것은 정본이라 하고, 정본을 제출하게 한 뒤 재판을 정지하라고 했다. Ground.stayDocument(제2호 서류를 제출했다)로 옮기면 사본 제출이라는 구절보다 더 말하게 된다. 사본만 제출된 상태를 말하는 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "채권자는 2008. 4. 23. 수원지방법원에 재항고인이 발행한 집행력있는 약속어음 공정증서 정본에 기하여 재항고인의 제3채무자들에 대한 물품대금 채권에 대한 압류 및 전부명령을 신청하였고" -/
  f1 : w.filed = some 20080423
  /-- [s7] 원문: "2008. 4. 25. 같은 법원 2008타채6383호로 채권압류 및 전부명령이 발령된 사실" -/
  f2 : w.ordered = some 20080425
  /-- [s7] 원문: "재항고인은 2008. 5. 15. 사법보좌관의 위 처분에 대하여 즉시항고를 한 후" -/
  f3 : w.final = some false
  /-- [s7] 원문: "2008. 4. 25. 같은 법원 2008타채6383호로 채권압류 및 전부명령이 발령된 사실" -/
  f4 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.order = some .transfer ∧ NewProcedure w ∧ w.final = some false := by
  exact ⟨hf.f4, Or.inl ⟨_, Or.inl hf.f1, by decide⟩, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20080423
    ordered := some 20080425
    final := some false
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2008Ma1140
