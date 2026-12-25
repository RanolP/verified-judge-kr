import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2006-09-28 선고 2004도6371 (출판물에의한명예훼손·대기환경보전법위반·모욕{인정된죄명:정보통신망이용촉진및정보보호등에관한법률위반(명예훼손)})

원문: precedent-kr `형사/대법원/대법원_2006-09-28_2004도6371.md` (sha256 `3e76922d3a0607b0…`).
문장 대장: `docs/defamation/ledger/2004도6371.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2004Do6371

namespace I1

/-!
## 쟁점 2004도6371-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s26] 원문: "원심의 판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 출판물에 의한 명예훼손죄의 비방의 목적과 관련한 법리오해, 채증법칙 위반 등의 위법이 없다."

**미증명** (no_facts): 공공의 이익이 아니라는 판단, 고의, 정당행위 부정, 특정을 말하는 구절이 이 부분에 없다. 원심의 피고인 1 부분은 심판범위 위법으로 파기됐다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "월간잡지에 게재" -/
  f1 : w.medium = some .magazine
  /-- [s19] 원문: "월간잡지에 게재" -/
  f2 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "명예훼손 정도를 함께 참작하여 보면" -/
  a1 : w.slanderPurpose
  /-- [s31] 원문: "사실의 적시에 해당하는 표현을 사용하였음이 분명" -/
  a2 : w.factStated
  /-- [s33] 원문: "사회적 가치 또는 평가를 침해하는 내용" -/
  a3 : w.defames

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .magazine
    reach := some .public
    slanderPurpose := True
    factStated := True
    defames := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004도6371-2 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s48] 원문: "고의와 비방의 목적이 인정된다고 판단한 것은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 정보통신망 게시 글에 의한 사실 적시, 피해자(공소외 2 주식회사 등)의 명예 훼손, 고의와 비방 목적을 인정한 원심 판단은 수긍되었다(s46~s48). 남는 것은 게시의 공개 범위를 말하는 구절과 공공의 이익이 아니라는 명시 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s53] 원문: "정보통신망에 게시한 글" -/
  f1 : w.medium = some .internet

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s48] 원문: "고의와 비방의 목적이 인정" -/
  a1 : w.intent
  /-- [s48] 원문: "고의와 비방의 목적이 인정" -/
  a2 : w.slanderPurpose
  /-- [s55] 원문: "정당행위에 해당하지 아니한다" -/
  a3 : ¬ w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .internet
    intent := True
    slanderPurpose := True
    socialNormOk := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2004Do6371
