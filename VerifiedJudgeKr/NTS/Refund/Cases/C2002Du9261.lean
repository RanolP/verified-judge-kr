import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2004-08-16 선고 2002두9261 (상속세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-08-16_2002두9261.md` (sha256 `26babcecc32e782c…`).
문장 대장: `docs/nts45/ledger/2002두9261.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2002Du9261

namespace I1

/-!
## 쟁점 2002두9261-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s11] 원문: "감액경정청구 당시 주장하지 아니하였던 사항도 그 거부처분 취소소송에서 새로이 주장할 수 있다고 할 것이니"

**미증명** (rule_gap): 이 쟁점은 감액경정청구 거부처분 취소소송의 심판 대상 범위(청구 때 주장하지 않은 위법사유를 소송에서 새로 주장할 수 있는가)다. 규칙은 경정청구의 적법 요건(청구권자·대상·기간·사유)만 담고 있고 심판 대상에 관한 명제가 없다. 법원은 청구권자·기간 등 적법 요건을 판단하지 않았고, 기한 내 신고 여부·법정신고기한·청구일을 말하는 인정사실 구절도 없다(s10의 요건 서술은 법령 내용이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고들은 이 사건 감액경정청구를 하면서" -/
  f1 : w.subject = .tax

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .tax }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2002Du9261
