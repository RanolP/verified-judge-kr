import VerifiedJudgeKr.Gift.Presumption.Rules

/-!
# 대법원 1989-09-12 선고 88누10916 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-09-12_88누10916.md` (sha256 `17f66324027648cc…`).
문장 대장: `docs/gift44/ledger/88누10916.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Presumption.Cases.C88Nu10916

namespace I1

/-!
## 쟁점 88누10916-1 — hold-out(사후 검증)

법원의 결론: 증여로 추정할 수 없다(요건이 없거나 양도가 없거나 적용 제외에 해당한다)
[s11] 원문: "이를 과세원인으로 하여 증여세를 부과함은 위법하다고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: rescission_before_assessment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제29조의2 제1항" -/
  f1 : w.statute = .inheritanceTaxAct
  /-- [s11] 원문: "1987.6.12.에 해제를 원인으로 말소하였다" -/
  f2 : w.rescinded = true
  /-- [s11] 원문: "1987.6.12.에 해제를 원인으로 말소하였다" -/
  f3 : w.cancelDate = 19870612
  /-- [s11] 원문: "피고는 1987.7.1. 위 소외인 앞으로의 소유권이전등기를 문제삼아 이 사건 증여세등을 부과하였다" -/
  f4 : w.assessDate = 19870701
  /-- [s11] 원문: "그의 처인 소외 최정옥 명의로 매매를 원인으로 한 소유권이전등기를마쳤다가" -/
  f5 : w.transferee = .spouse
  /-- [s11] 원문: "그의 처인 소외 최정옥 명의로 매매를 원인으로 한 소유권이전등기를마쳤다가" -/
  f6 : w.conveyed = true
  /-- [s11] 원문: "원고는 1986.12.2. 이 사건에서 문제가 된 부동산을 그의 처인 소외 최정옥 명의로 매매를 원인으로 한 소유권이전등기를마쳤다가" -/
  f7 : w.transferDate = 19861202

theorem holding (w : World) (hf : Findings w) : ¬ Taxable44 w := by
  exact not_taxable44_of_noTransfer w (noTransfer_of_rescinded w hf.f1 hf.f2 (by simp [hf.f3, hf.f4]) (by simp [hf.f3]))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statute := .inheritanceTaxAct
    rescinded := true
    cancelDate := 19870612
    assessDate := 19870701
    transferee := .spouse
    conveyed := true
    transferDate := 19861202 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C88Nu10916
