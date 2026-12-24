import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 1989-11-10 선고 88누7996 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-11-10_88누7996.md` (sha256 `5229bc4219500db3…`).
문장 대장: `docs/nts22/ledger/88누7996.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C88Nu7996

namespace I1

/-!
## 쟁점 88누7996-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s146] 원문: "이 점을 지적하는 한도내에서 논지는 이유가 있고"

**미증명** (court_undetermined): 원고 오직택이 구 상속세법 시행령 제19조 제2항 각 호의 자인지 심리되지 않아(s144) 다른 상속인 4인에게 통지 효력이 미치는지 결론 없이 파기환송했다. 남은 사실: 오직택의 그 자격.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "상속세 금 233,515,620원" -/
  f1 : w.tax = some .inheritance
  /-- [s18] 원문: "원고 오직택 1인에게 만 송달하였다" -/
  f2 : w.noticedToRepresentative = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.representativeQualifies = some true → NoticedToPlaintiff w := by
  exact fun h => .representative hf.f1 hf.f2 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .inheritance
    noticedToRepresentative := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C88Nu7996
