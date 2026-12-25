import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2000-05-12 선고 99도5734 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2000-05-12_99도5734.md` (sha256 `107b92306d781270…`).
문장 대장: `docs/defamation/ledger/99도5734.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C99Do5734

namespace I1

/-!
## 쟁점 99도5734-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s10] 원문: "피고인과 위 피해자의 관계, 위 게시내용에 포함된 사실이 진실한 사실이기는 하나 위 피해자를 비방하는 취지가 게시내용의 주조를 이루고 있는 등 표현의 방법과 위 전자게시판은 위 공단의 임직원 모두가 열람할 수 있는 점 및 피고인의 이 사건 범행에 의하여 훼손되거나 훼손될 수 있는 위 피해자의 명예의 침해 정도 등에 비추어 보면, 이 사건 범행이 오로지 공공의 이익에 관한 것이라고는 할 수 없다는 원심의 판단은 옳게 수긍이 가고, 거기에 지적하는 바와 같은 심리미진, 채증법칙 위배로 인한 사실오인, 명예훼손죄의 위법성 조각사유에 관한 법리오해의 위법이나 이유불비의 잘못은 없다."

**미증명** (no_facts): 게시 글 원문, '게시내용에 포함된 사실', 대상 피해자, 비방하는 취지와 공공의 이익 부정은 판결문에 있다. 고의와 사회상규에 위배된다는 판단을 말하는 구절이 없다(다툼은 제310조뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "전자게시판은 위 공단의 임직원 모두가 열람할 수 있는" -/
  f1 : w.reach = some .public

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "진실한 사실이기는 하나" -/
  a1 : w.mainPartTrue
  /-- [s10] 원문: "오로지 공공의 이익에 관한 것이라고는 할 수 없다" -/
  a2 : ¬ w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    mainPartTrue := True
    publicInterest := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C99Do5734
