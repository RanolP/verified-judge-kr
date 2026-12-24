import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2008-11-13 선고 2006도7915 (출판물에의한명예훼손·공문서변조·변조공문서행사)

원문: precedent-kr `형사/대법원/대법원_2008-11-13_2006도7915.md` (sha256 `d5527a13f8590926…`).
문장 대장: `docs/defamation/ledger/2006도7915.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2006Do7915

namespace I1

/-!
## 쟁점 2006도7915-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s44] 원문: "이와 같은 취지에서 피고인이 피해자의 지시에 의하여 감사가 중단되었다고 공표한 것이 허위의 사실을 적시하였다고 인정하기 어렵다고 한 원심의 판단은 정당하고, 거기에 상고이유에서 주장하는 것과 같은 채증법칙 위배, 명예훼손에 관한 법리오해 등의 위법이 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 허위 증명 부족 판단 하나로 닫힌다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s48] 원문: "피고인은 양심선언 당시" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s43] 원문: "그러한 공표사실이 허위라는 점에 대한 합리적 의심의 여지가 충분" -/
  a1 : ¬ w.falsityProven

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    falsityProven := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006도7915-2 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s54] 원문: "피고인에게 그 공표내용이 허위사실이라는 인식이 있었다고 인정하기 어렵다고 한 원심의 판단은 정당하므로, 원심의 위와 같은 잘못은 판결 결과에 영향을 미친 바 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 허위 증명 부족·허위 인식 부정 판단만으로 닫힌다. 허위 인식 판단의 '상당한 근거' 문장은 가정형('설령')에 붙어 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s48] 원문: "피고인은 양심선언 당시" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s48] 원문: "구체적인 사실을 적시한 것이라고 보아야 한다" -/
  a1 : w.factStated
  /-- [s52] 원문: "검사의 적극적인 증명이 있다고 볼 수 없다" -/
  a2 : ¬ w.falsityProven
  /-- [s53] 원문: "허위라는 인식이 있었다고 보기는 어렵다" -/
  a3 : ¬ w.knewFalse
  /-- [s53] 원문: "믿을 만한 상당한 근거가 있다고 할 것" -/
  a4 : w.beliefReason

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    factStated := True
    falsityProven := False
    knewFalse := False
    beliefReason := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2006도7915-3 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s62] 원문: "이와 같은 취지의 원심의 판단은 정당하고, 거기에 상고이유에서 주장하는 명예훼손에 관한 법리오해 등의 위법이 있다고 할 수 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 비방 목적 부인은 공공의 이익과 특별한 사정 판단만으로 닫힌다. '자료도 없다'는 특별한 사정의 증명 부재를 옮긴 것이다. 매체(유인물 배포와 신문 보도)가 판단에서 쓰이지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s48] 원문: "피고인은 양심선언 당시" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s61] 원문: "공공의 이익을 위하여 한 것이라고 보기에 충분" -/
  a1 : w.publicInterest
  /-- [s61] 원문: "악의적이거나 현저히 상당성을 잃은 공격에 해당한다고 볼 자료도 없는 점" -/
  a2 : ¬ w.specialMalice

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    publicInterest := True
    specialMalice := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Crim.DefamationLedger.Cases.C2006Do7915
