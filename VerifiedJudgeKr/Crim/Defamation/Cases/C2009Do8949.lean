import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2009-11-12 선고 2009도8949 (무고·출판물에의한명예훼손)

원문: precedent-kr `형사/대법원/대법원_2009-11-12_2009도8949.md` (sha256 `8a1d896ba6c45dbf…`).
문장 대장: `docs/defamation/ledger/2009도8949.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2009Do8949

namespace I1

/-!
## 쟁점 2009도8949-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s46] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 간다."

**미증명** (no_facts): 기자에게 피해자 실명을 거론하며 폭행 상해라는 허위사실을 적시해 비방 목적으로 기사 자료를 제공했고 기사가 공표되었다는 원심 인정은 수긍되었다(s44~s47). 남는 것은 고의·위법성조각 배척의 명시 판단과 해당 매체가 제309조의 출판물인지(게재 형태)를 말하는 구절이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s44] 원문: "기자인" -/
  f1 : w.toldTo = some .journalist

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s45] 원문: "피해자를 비방할 목적으로" -/
  a1 : w.slanderPurpose
  /-- [s45] 원문: "허위사실을 적시함으로써" -/
  a2 : w.knewFalse

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    toldTo := some .journalist
    slanderPurpose := True
    knewFalse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2009Do8949
