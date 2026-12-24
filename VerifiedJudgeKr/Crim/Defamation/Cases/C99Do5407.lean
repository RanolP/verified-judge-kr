import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2000-10-10 선고 99도5407 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2000-10-10_99도5407.md` (sha256 `95c1265ee2ced42d…`).
문장 대장: `docs/defamation/ledger/99도5407.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C99Do5407

namespace I1

/-!
## 쟁점 99도5407-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s9] 원문: "원심과 원심이 유지한 제1심판결이 채용한 증거들을 기록에 비추어 살펴보면, 피고인이 작성하여 배포한 보도자료의 기재내용은 허위이며 피고인이 미필적으로라도 위 보도자료의 내용이 허위라는 점을 인식하였다고 한 원심의 사실인정 및 판단한 것은 정당한 것으로 보이고, 거기에 채증법칙을 위반하여 사실을 오인하였거나 명예훼손죄에 대한 법리를 오해한 위법이 있다고 볼 수 없다."

**미증명** (no_facts): 유죄 목표에 필요한 고의(intent)와 사회상규 위배(¬socialNormOk)를 말하는 구절이 없다. s16은 지시를 받았다는 사정만으로 위법성이 없다고 할 수 없다고만 한다. 비방 목적·매체(제309조)도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "기자들에게 배포한 사실" -/
  f1 : w.reach = some .public
  /-- [s11] 원문: "기자들에게 배포한" -/
  f2 : w.toldTo = some .journalist

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (5개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "보도자료의 기재내용은 허위이며" -/
  a1 : w.falsityProven
  /-- [s9] 원문: "미필적으로라도 위 보도자료의 내용이 허위라는 점을 인식하였다고" -/
  a2 : w.knewFalse
  /-- [s14] 원문: "피해자의 명예 역시 훼손되었다고 보아야 할 것" -/
  a3 : w.identified
  /-- [s14] 원문: "3.19 동지회 소속 교사들에 대한 허위의 사실을 적시함으로써" -/
  a4 : w.factStated
  /-- [s14] 원문: "3.19 동지회 소속 교사들 모두에 대한 명예가 훼손되었다" -/
  a5 : w.defames

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    toldTo := some .journalist
    falsityProven := True
    knewFalse := True
    identified := True
    factStated := True
    defames := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C99Do5407
