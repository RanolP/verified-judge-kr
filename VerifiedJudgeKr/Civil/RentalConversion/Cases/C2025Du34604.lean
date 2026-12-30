import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2026-01-29 선고 2025두34604 (증여세부과처분취소[공공건설 임대주택을 건설·분양한 자회사의 발행주식 가치를 평가함에 있어 임대보증금 및 매매예약 합의금 부채의 원본 회수기간이 장기성 부채로서 현재가치 할인평가 대상이 되는지 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2026-01-29_2025두34604.md` (sha256 `74c11b023f8a9c8a…`).
문장 대장: `docs/rent21/ledger/2025두34604.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2025Du34604

namespace I1

/-!
## 쟁점 2025두34604-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s45] 원문: "임대개시일로부터 5년이 지난 시점에 일률적으로 매매예약 합의에 따른 조기분양전환이 이루어진다거나"

**미증명** (court_undetermined): 증여세 사건의 주식 평가에서 부채의 회수기간을 정하는 전제로 다룬 판단이다. 법원은 5년 시점에 조기분양전환이 일률적으로 이루어진다고 단정하기 어렵다고 하고 더 심리하라고 파기환송했다. 실제 매각이나 분양전환의 효력, 임차인의 자격에 관한 결론은 없고, 사전 합의와 부채 평가는 규칙이 다루지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "‘공공건설임대주택’이다" -/
  f1 : w.publicBuilt = some true
  /-- [s36] 원문: "임대의무기간이 10년임을 전제로 정하고 있을" -/
  f2 : w.dutyYears = some 10

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    dutyYears := some 10 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RentalConversion.Cases.C2025Du34604
