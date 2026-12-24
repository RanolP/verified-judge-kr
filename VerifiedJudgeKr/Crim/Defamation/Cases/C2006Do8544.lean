import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2007-05-10 선고 2006도8544 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2007-05-10_2006도8544.md` (sha256 `4c64cd992c54b6f8…`).
문장 대장: `docs/defamation/ledger/2006도8544.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2006Do8544

namespace I1

/-!
## 쟁점 2006도8544-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s9] 원문: "위와 같은 방송보도를 접한 일반 시청자들로서는 학교에 리베이트를 제공하여 급식업체로 선정된 대상업체가 (상호 생략)유통임을 충분히 인식할 수 있었을 뿐만 아니라 피고인에 대하여 명예훼손의 고의가 인정된다고 판단한 것은 정당하고, 거기에 상고이유의 주장과 같이 채증법칙 위반 또는 심리미진으로 인한 사실오인이나 법리오해 등의 위법이 없다."

**미증명** (no_facts): 사실 적시·저하 내용·공공의 이익·정당행위를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "방송된 광주문화방송 뉴스시간에" -/
  f1 : w.reach = some .public
  /-- [s9] 원문: "방송된 광주문화방송 뉴스시간에" -/
  f2 : w.medium = some .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "대상업체가 (상호 생략)유통임을 충분히 인식할 수 있었을 뿐만 아니라" -/
  a1 : w.identified
  /-- [s9] 원문: "명예훼손의 고의가 인정된다" -/
  a2 : w.intent
  /-- [s12] 원문: "사실이 진실한 것이 아님에도 불구하고" -/
  a3 : ¬ w.mainPartTrue
  /-- [s12] 원문: "진실하다고 믿은 데에 상당한 이유가 있다고 보기는 어렵다" -/
  a4 : ¬ w.beliefReason

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    medium := some .other
    identified := True
    intent := True
    mainPartTrue := False
    beliefReason := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2006Do8544
