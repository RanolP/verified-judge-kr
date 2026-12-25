import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2005-07-15 선고 2004도1388 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2005-07-15_2004도1388.md` (sha256 `c86f974906112506…`).
문장 대장: `docs/defamation/ledger/2004도1388.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2004Do1388

namespace I1

/-!
## 쟁점 2004도1388-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s8] 원문: "관계 증거들을 기록에 비추어 살펴보면, 원심의 위와 같은 인정과 판단은 정당하고, 거기에 상고이유의 주장과 같은 채증법칙 위반으로 인한 사실오인, 명예훼손죄에 있어서 위법성조각사유에 관한 법리오해 등의 위법은 없다."

**미증명** (no_facts): 피해자 특정·사회적 평가 저하·고의를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "28명이 참석하여" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "구체적 사실의 적시이고 단순한 의견의 표명이 아닐 뿐 아니라" -/
  a1 : w.factStated
  /-- [s8] 원문: "오로지 공공의 이익에 관한 때에 해당한다고 할 수 없다" -/
  a2 : ¬ w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    factStated := True
    publicInterest := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004도1388-2 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s20] 원문: "따라서 원심이 공소사실 2, 3항 각 문건의 배포가 오로지 공공의 이익에 관한 경우에 해당하여 형법 제310조에 따라 위법성이 조각된다는 피고인의 주장을 배척하고 이 부분 각 공소사실을 유죄로 인정한 조치는 명예훼손죄에 있어서 위법성조각사유에 관한 법리를 오해함으로써 판결 결과에 영향을 미친 위법을 저지른 것이라고 할 것이므로, 이 점을 지적하는 상고이유의 주장은 이유 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 제310조 조각은 '객관적 사실 일치'와 '공공의 이익' 판단만으로 닫힌다. 안내문(55세대 배포)과 우편물(17명 발송)의 배포 범위 사실은 제310조 규칙에서 쓰이지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "위 아파트 동대표 15명과 노인회 회장 등에게 등기우편으로 발송" -/
  f1 : w.reach = some .few

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "대체로 객관적인 사실과 일치" -/
  a1 : w.mainPartTrue
  /-- [s19] 원문: "객관적으로 볼 때 공공의 이익에 관한 것이라고 볼 수 있고" -/
  a2 : w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    mainPartTrue := True
    publicInterest := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2004Do1388
