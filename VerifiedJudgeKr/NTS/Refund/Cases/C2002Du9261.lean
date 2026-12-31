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

이 판결이 스스로 세운 법리로 증명함: new_plea
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 거부처분 취소소송" -/
  f1 : w.refusalSuit = some true
  /-- [s8] 원문: "이 사건 거부처분 당시까지 원고가 주장하지 아니한 상속재산가액 산정의 위법 여부" -/
  f2 : w.plea = some .notRaisedAtClaim
  /-- [s8] 원문: "원고들은 이 사건 감액경정청구를 하면서" -/
  f3 : w.subject = .tax

theorem holding (w : World) (hf : Findings w) : PleaOpen w := by
  exact ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    refusalSuit := some true
    plea := some .notRaisedAtClaim
    subject := .tax }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2002Du9261
