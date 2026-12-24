import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2014-07-24 선고 2011두14227 (종합토지세부과처분등무효확인)

원문: precedent-kr `세무/대법원/대법원_2014-07-24_2011두14227.md` (sha256 `d1ab8bcad84e45ee…`).
문장 대장: `docs/nts22/ledger/2011두14227.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2011Du14227

namespace I2

/-!
## 쟁점 2011두14227-2 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s45] 원문: "이 사건 소득금액변동통지가 항고소송의 대상이 되는 행정처분에 해당하지 아니한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: notice_disposition, recipient_period_end
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "위 소득처분에 따라 원고에게" -/
  f1 : w.disposedAsIncome = some true
  /-- [s35] 원문: "원고에게 소득금액변동통지를 하였다가, 2007. 10. 8. 소득금액을 220,011,000원으로 감액하여 통지" -/
  f2 : w.noticeTo = some .recipient

theorem holding (w : World) (hf : Findings w) : ¬ NoticeIsDisposition w := by
  rintro ⟨_, r, hr, ha⟩
  rw [hf.f2] at hr
  injection hr with hr
  subst hr
  cases ha

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disposedAsIncome := some true
    noticeTo := some .recipient }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Correction.Cases.C2011Du14227
