import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1991-05-28 선고 88누7248 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-05-28_88누7248.md` (sha256 `f8cc10ec0d6c9839…`).
문장 대장: `docs/cit52/ledger/88누7248.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C88Nu7248

namespace I1

/-!
## 쟁점 88누7248-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s8] 원문: "원심판결에는 법인의 부당행위계산 부인에 있어서의 특수관계성립에 관한 법리오해의 위법이 있다 할 것이고"

**미증명** (court_undetermined): 대법원은 납세의무자가 출자자로서 피출자법인과 거래한 경우에도 구 시행령 제46조 제1항 제1호의 특수관계가 성립한다는 법리만 밝히고 파기환송했다. 배당금 유보가 조세부담을 부당히 감소시켰는지(유형, 경제적 합리성)에 관한 결론이 없다. 또 규칙의 Related는 구 시행령에서 납세의무자 기준 관계만 보므로(쌍방관계는 2012년 이후) 이 판결의 법리(출자자-피출자 쌍방 성립)를 담고 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s7] 원문: "원고법인이 위 소외회사의 주주이면서도" -/
  f3 : ∃ h : Holding, Tie.shareholder h ∈ w.tiesFromCounterparty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tiesFromCounterparty := [.shareholder {}] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨{}, by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C88Nu7248
