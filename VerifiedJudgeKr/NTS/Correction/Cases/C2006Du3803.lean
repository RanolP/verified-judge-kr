import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2006-08-25 선고 2006두3803 (소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-08-25_2006두3803.md` (sha256 `1a328e163e979826…`).
문장 대장: `docs/nts22/ledger/2006두3803.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2006Du3803

namespace I1

/-!
## 쟁점 2006두3803-1 — 보정용

법원의 결론: 납세자의 주장을 받아들인다
[s9] 원문: "적법한 소득금액변동통지가 없는 상태에서 이루어진 이 사건 징수처분은 위법하다고 본 결론에 있어서는 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: notice_required
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "해외 현지법인에 대한 기타소득으로 처분하여" -/
  f1 : w.disposedAsIncome = some true
  /-- [s8] 원문: "2001. 12. 26. 이 사건 소득금액변동통지상의 소득금액을 모두 "0"으로 정정하는 내용의 소득금액변동정정통지" -/
  f2 : w.noticeZeroedOn = some 20011226
  /-- [s8] 원문: "다시 2003. 6. 2. 원고에 대하여 이 사건 원천징수액을 징수고지" -/
  f3 : w.collectionOn = some 20030602
  /-- [s8] 원문: "다시 소득금액변동통지를 하지는 아니한" -/
  f4 : w.renoticedBeforeCollection = some false

theorem holding (w : World) (hf : Findings w) : CollectionWithoutNotice w := by
  exact ⟨hf.f1, 20011226, 20030602, hf.f2, hf.f3, by decide, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disposedAsIncome := some true
    noticeZeroedOn := some 20011226
    collectionOn := some 20030602
    renoticedBeforeCollection := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C2006Du3803
