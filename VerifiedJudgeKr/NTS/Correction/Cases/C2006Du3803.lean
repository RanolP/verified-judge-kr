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

**미증명** (no_facts): 통지를 취소·철회했다는 이 법원의 판단이나 수긍한 평가가 없다. 사실은 금액을 모두 0으로 정정한 통지(s8)까지다. 원심은 "철회하였거나 적어도 …뜻을 통지한 것"이라고 선택적으로 평가했고(s8), 대법원은 이유 설시가 다소 미흡하다며 결론만 수긍했다(s9). s9의 "적법한 소득금액변동통지가 없는 상태"는 결론 문장이라 전제로 받지 않는다. 0원 정정이 취소·철회에 해당하는지는 사람이 정할 법 해석이다.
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

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.noticeRevoked → CollectionWithoutNotice w := by
  exact fun h => ⟨hf.f1, h, ⟨20030602, hf.f3⟩, hf.f4⟩

#assert_no_extra_axioms partial_holding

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
