import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2012-06-14 선고 2012두3200 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-06-14_2012두3200.md` (sha256 `49c95af5893b636c…`).
문장 대장: `docs/inh60/ledger/2012두3200.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2012Du3200

namespace I1

/-!
## 쟁점 2012두3200-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "이러한 원심 판단에는 상증세법 제35조 제2항 등에서 규정하는 ‘시가’에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 보충적 평가액도 법 제35조 제2항의 고가양도 판단 기준인 시가에 해당할 수 있다는 법리만 밝히고, 그와 달리 본 원심을 법리오해로 파기환송했다. 이 사건 주식의 시가를 산정하기 어려운지(HardToAssess w), 보충적 평가방법을 법령대로 적용했는지(w.suppApplied)는 판단하지 않았고 그런 구절도 없다. 과세관청의 평가가 적법하다는 결론은 내려지지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2006. 12. 30. 법률 제8139호로 개정되기 전의 것) 제35조 제2항, 제60조 제2항, 제3항" -/
  f1 : w.act = some .ietga
  /-- [s11] 원문: "비상장주식인 이 사건 주식" -/
  f2 : w.asset = .unlistedShare
  /-- [s11] 원문: "피고들은 상증세법 제63조 제1항 제1호 (다)목에 따라 평가한 이 사건 주식 1주당 가액 14,676원을 기준으로" -/
  f3 : w.method = .supplementary
  /-- [s11] 원문: "이 사건 증여세 부과처분을 한 사실" -/
  f4 : w.cause = .gift

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    asset := .unlistedShare
    method := .supplementary
    cause := .gift }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2012Du3200
