import VerifiedJudgeKr.Basic

/-!
# 상속세 및 증여세법 제44조·제45조, 시행령 제33조·제34조: 증여추정 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/상속세및증여세법/…/index.tsv`와
`docs/gift44/rules.json`, 개정 이력은 `docs/gift44/versions.md`에 있다. 각 정의 옆에 조문 번호와 공포번호·적용례를 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 날짜, 금액, 가족관계, 처분 방식 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/gift44/rules.json`의 `evaluative` 목록): 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
   증명책임이 과세관청에 있는 요건(`donorWealth`, `closeAtTransfer`)은 "증명되었다(인정된다)"는 뜻으로 읽는다.
3. **규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리는 `[법리]`로 표시하고 출처 판결을 `rules.json`의 `doctrines`에 적는다.

## 구 상속세법(1996. 12. 31.까지의 증여분)

구 상속세법(법률 제5193호로 전부개정되기 전) 원문은 이 저장소와 legalize-kr에 없다.
그 시기 규칙은 **이 영역 판결문이 조문 내용이나 법리로 말한 것만** 옮겼고 정의마다 출처 판결을 적었다.
제34조 제2항의 문언(특수관계 있는 자에게 양도한 재산을 그 자가 양수일로부터 3년 이내에 당초 양도자의 배우자 또는
직계존비속에게 다시 양도한 경우)은 이 영역 밖의 대법원 판결 86누836, 92누3175가 조문을 그대로 적은 것을 옮겼다.
판결문이 말하지 않은 구법 조문(제3항 제1~4호, 시행령 제41조 제2항의 제6호 아닌 호 등)은 옮기지 않았다.

## 결론 술어

* 제44조(구 상속세법 제34조): 본문 요건 `Presumed44 w`, 양도 자체를 부정하는 법리 `NoTransfer w`, 적용 제외 `Excluded44 w`.
  이 조문으로 과세할 수 있으려면 셋이 함께 맞아야 한다(`Taxable44 w`).
* 제45조(구법 시기에는 판례 법리): 법리상 추정 요건 `FundPresumed w`, 조문상 적용 제외 `FundOut w`.
  추정되거나 증여가 따로 증명되어야 과세할 수 있다(`FundTaxable w`).

단서·예외는 본문 요건과 따로 둔다. 예외가 "없다"는 것은 판결문에 문장이 없는 한 전제할 수 없기 때문이다.
사람 검토 전이다.
-/

namespace VJK.Gift.Presumption

/-! ## 원자 사실의 어휘 -/

/-- 판결문이 적용 법률로 적은 이름. -/
inductive Statute
  /-- (구) 상속세법: 1996. 12. 30. 법률 제5193호로 전부개정되기 전의 법률. -/
  | inheritanceTaxAct
  /-- 상속세 및 증여세법: 법률 제5193호 이후. -/
  | inheritanceGiftTaxAct
  deriving Repr, DecidableEq

/-- 당초 양도자에서 본 양수인의 가족관계(사실). -/
inductive Kin
  | spouse
  | linealAscendant
  | linealDescendant
  /-- 배우자도 직계존비속도 아니다. -/
  | other
  deriving Repr, DecidableEq

/-- 재산이 배우자등에게 넘어간 방식(법 제44조 제3항 제1~4호가 가르는 범위). -/
inductive Disposal
  /-- 법원의 결정으로 경매절차에 따라 처분되었다. -/
  | auction
  /-- 파산선고로 처분되었다. -/
  | bankruptcy
  /-- 국세징수법에 따라 공매되었다. -/
  | publicSale
  /-- 증권거래소(유가증권시장)를 통해 유가증권이 처분되었다(시간외대량매매 제외). -/
  | exchange
  /-- 협회중개시장·코스닥시장을 통해 처분되었다(시간외대량매매 제외). -/
  | kosdaq
  /-- 다자간매매체결회사를 통해 처분되었다(영 제33조 제2항 제2호의 거래 방법 제외). -/
  | ats
  /-- 증권시장의 시간외대량매매 방법으로 매매되었다(당일 종가 매매 제외. 시행규칙 제10조의6). -/
  | offHours
  /-- 그 밖의 일반 거래(매매 등). -/
  | ordinary
  deriving Repr, DecidableEq

/-- 양수인이 대가를 지급한 재원(영 제33조 제3항 제2호·제3호). -/
inductive PaySource
  /-- 이미 과세(비과세·감면 포함)받았거나 신고한 소득금액. -/
  | reportedIncome
  /-- 이미 과세받았거나 신고한 상속·수증재산의 가액. -/
  | reportedInheritanceGift
  /-- 소유재산을 처분한 금액. -/
  | ownAssetProceeds
  deriving Repr, DecidableEq

/-- 제45조가 문제 삼는 자금의 종류. -/
inductive FundKind
  /-- 재산취득자금(제45조 제1항). -/
  | acquisition
  /-- 채무상환자금(제45조 제2항). -/
  | debtRepayment
  deriving Repr, DecidableEq

/-- 자금 출처의 종류(영 제34조 제1항 각 호). -/
inductive SourceKind
  /-- 제1호: 신고하였거나 과세(비과세·감면 포함)받은 소득금액. -/
  | reportedIncome
  /-- 제2호: 신고하였거나 과세받은 상속·수증재산의 가액. -/
  | reportedInheritanceGift
  /-- 제3호: 재산을 처분한 대가로 받은 금전. -/
  | disposalProceeds
  /-- 제3호: 부채를 부담하고 받은 금전. -/
  | borrowing
  /-- 구 제4호(대통령령 제15971호로 삭제): 국세청장이 정한 기준에 따라 자금출처가 입증되는 것으로 인정한 금액. -/
  | ntsRecognized
  /-- 각 호의 어느 것도 아닌 출처. -/
  | other
  deriving Repr, DecidableEq

/-- 법원이 인정한 자금 출처 하나. -/
structure Source where
  kind : SourceKind
  /-- 금액(원). -/
  amount : Won
  /-- 그 금전을 당해 재산의 취득·채무의 상환에 직접 사용했다(제3호의 요건).
  기본값을 두지 않는다. 판결문에 직접 사용했다는 인정이 없으면 `true`로 적을 수 없다. -/
  directlyUsed : Bool
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  -- 판결문이 적용 법률로 적은 이름.
  statute : Statute
  -- 판결문이 "구 상속세 및 증여세법(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 none.
  lawBefore : Option Nat
  -- 판결문이 "구 상속세 및 증여세법 시행령(… 대통령령 제n호로 개정되기 전의 것)"이라고 적은 n.
  decreeBefore : Option Nat
  -- 제44조(구 상속세법 제34조): 배우자등에게 양도
  -- 당초 양도자에서 본 (최종) 양수인의 가족관계.
  transferee : Kin
  -- 당초 양도자가 그 배우자등(`transferee`) 앞으로 직접 재산을 양도했다(매매 등을 원인으로 한 이전등기 포함).
  -- 제3자(중간 양수자)에게서 배우자등이 양수한 것(제2항의 꼴)은 여기에 적지 않는다.
  conveyed : Bool
  -- 배우자등이 양수한 날(제2항이면 중간 양수자가 배우자등에게 다시 양도한 날).
  transferDate : Date
  -- (제2항) 중간 양수자가 당초 양도자에게서 양수한 날.
  firstTransferDate : Date
  -- 양도계약이 해제되어 그 해제를 원인으로 양수인 명의 등기가 말소되었다.
  rescinded : Bool
  -- 그 말소등기일.
  cancelDate : Date
  -- 그 건물을 신축해 소유권을 취득한 사람 앞으로 보존등기가 된 날.
  builderRegOn : Option Date
  -- 같은 건물에 양도인 앞으로 보존등기가 또 된 날.
  transferorRegOn : Option Date
  -- 양수인의 이전등기가 양도인 앞으로 된 그 보존등기에 터잡았다.
  onTransferorReg : Option Bool
  -- 양수인이 자기 자금으로 그 재산(또는 그것을 취득할 권리)을 마련했다.
  transfereeFunded : Option Bool
  -- 양수인이 그 재산(권리)을 처음부터 양도인 이름으로 해 두었다(명의신탁).
  trustedToTransferor : Option Bool
  -- 양수인이 그 명의를 자기 앞으로 되돌렸다(명의신탁 해지).
  trustEnded : Option Bool
  -- 미성년 자녀의 지분이 명의신탁약정에 따라 제3자(명의수탁자) 앞으로 이전등기된 날(양자 사이의 등기명의신탁).
  childShareTrustedOn : Option Date
  -- 미성년 자녀의 법정대리인인 친권자가 그 지분을 자기 명의로 이전했다.
  parentTookChildShare : Option Bool
  -- 증여세 부과처분(결정)일.
  assessDate : Date
  -- 친권자가 미성년 자녀를 대리하여 한 행위를 법원이 선임한 특별대리인이 했다(민법 제921조 제1항).
  specialAgent : Bool
  disposal : Disposal
  -- 권리의 이전·행사에 등기·등록을 요하는 재산을 서로 교환했다(영 제33조 제3항 제1호, 구 상속세법 시행령 제41조 제3항).
  registeredExchange : Bool
  -- 양수인이 대가를 지급한 사실이 입증된 경우 그 재원(영 제33조 제3항 제2호·제3호). 없으면 none.
  considerationFrom : Option PaySource
  -- (제2항 단서) 당초 양도자와 중간 양수자가 부담한 소득세 결정세액의 합계.
  incomeTaxSum : Option Won
  -- (제2항 단서) 배우자등이 증여받은 것으로 추정할 경우의 증여세액.
  presumedGiftTax : Option Won
  -- 제45조: 재산취득자금·채무상환자금
  fundKind : FundKind
  -- 재산 취득일 또는 채무 상환일.
  fundDate : Date
  -- 취득 당시 취득자에게 일정한(특별한) 직업이 있었다.
  regularJob : Option Bool
  -- 취득 당시 취득자에게 소득(수입)이 있었다.
  hasIncome : Option Bool
  -- 취득 당시 취득자에게 부동산·예금 같은 재산이 있었다.
  hasAssets : Option Bool
  -- 취득재산의 가액 또는 채무의 상환금액.
  fundAmount : Option Won
  -- 법원이 인정한 자금 출처 전부.
  sources : List Source
  -- 취득일·상환일 전 10년 이내의 재산취득자금·채무상환자금 합계(영 제34조 제2항).
  tenYearTotal : Option Won
  -- 국세청장이 정한 기준금액(영 제34조 제2항). 판결문에 있으면 적는다.
  ntsAmount : Option Won
  -- 평가적 원시 술어
  -- [평가] 배우자등 앞 이전의 원인행위가 부존재·무효이거나 그 이전등기가 효력이 없다.
  transferVoid : Prop
  -- [평가] 친권자가 한 그 행위가 친권자와 자 사이의 이해상반행위다(민법 제921조 제1항).
  conflictAct : Prop
  -- [평가] 본인이 뒤에 추인했다는 등 그 행위를 무효로 보지 않을 특별한 사정이 있다.
  wardRatified : Prop
  -- [평가] 양수인이 그 재산(명의)을 양도인에게 신탁해 두었다가 신탁을 해지하고 명의를 되돌려 받은 것이다.
  trustReturn : Prop
  -- [평가] 양수인이 상당한 대가(반대급여)를 지급하고 양도받은 사실이 명백히 인정된다(구 상속세법 제34조 제3항 제5호).
  fairConsideration : Prop
  -- [평가] 중간 양수자가 당초 양도자의 특수관계인(구 상속세법: 대통령령이 정하는 특수관계 있는 자)이다. 범위 조문은 옮기지 않았다.
  intermediaryRelated : Prop
  -- [평가] 과세원인 발생 당시 중간 양수자가 당초 양도자와 친한 관계에 있음이 인정된다(구 상속세법 시행령 제41조 제2항 제6호 "양도자의 친지").
  closeAtTransfer : Prop
  -- [평가] 당초 양도자가 중간 양수자에게 한 이전이 채무담보의 목적이었다.
  securityTransfer : Prop
  -- [평가] 취득자(채무자)에게 일정한 직업과 상당한 재력·소득이 있다.
  ownMeans : Prop
  -- [평가] 취득자금(상환자금)의 출처에 관하여 납득할 만한 입증(충분한 소명)이 있다.
  sourceExplained : Prop
  -- [평가] 직계존속·배우자 등에게 그 자금을 증여할 만한 재력이 있음이 증명되었다.
  donorWealth : Prop
  -- [평가] 추정에 기대지 않고도 그 자금을 증여받은 사실이 증거로 인정된다.
  giftProven : Prop

/-! ## 조문 버전

판결문에 "제n호로 개정되기 전의 것" 표기가 있으면 그 공포번호로, 없으면 증여로 추정되는 날(양도일, 취득일·상환일)과
부칙 적용례로 고른다. 선고일은 쓰지 않는다. 법률 제5193호 부칙 제2조, 제5582호 부칙 제2항, 제6301호·제7010호 부칙 제2조,
대통령령 제15509호 부칙 제2항, 제15971호·제25195호 부칙 제2조는 모두 "시행 후 증여하는 분부터"다. -/

/-- 구 상속세법이 적용된다(판결문이 그 법률을 적용 법조로 적었다). -/
def OldAct (w : World) : Prop := w.statute = .inheritanceTaxAct

/-- 상속세 및 증여세법이 적용된다. -/
def NewAct (w : World) : Prop := w.statute = .inheritanceGiftTaxAct

/-- 판결문 표기상 법률이 개정 `amend`(법률 공포번호)를 포함한다(표기가 없으면 날짜 조건만 본다). -/
def lawHas (w : World) (amend : Nat) : Prop :=
  match w.lawBefore with
  | some n => amend < n
  | none => True

/-- 판결문 표기상 법률이 개정 `amend` 전의 것이다. -/
def lawLacks (w : World) (amend : Nat) : Prop :=
  match w.lawBefore with
  | some n => n ≤ amend
  | none => False

/-- 판결문 표기상 시행령이 개정 `amend`(대통령령 공포번호)를 포함한다. -/
def decreeHas (w : World) (amend : Nat) : Prop :=
  match w.decreeBefore with
  | some n => amend < n
  | none => True

/-! ## 제44조 제1항·제2항 (구 상속세법 제34조 제1항): 본문 요건 -/

/-- 배우자 또는 직계존비속("배우자등")이다. 법 제44조 제1항. 구 상속세법 제34조 제1항도 같다(87누95, 88누10916). -/
def SpouseOrLineal : Kin → Prop
  | .spouse | .linealAscendant | .linealDescendant => True
  | .other => False

/-- 법 제44조 제1항(법률 제5193호~): 배우자등에게 양도한 재산.
구 상속세법 제34조 제1항: 배우자등에게 양도한 재산은 증여한 것으로 "본다".
[법리 deemed_rebuttable] 그 "본다"는 대가 지급의 반증을 배제하지 않는다(89누4949). 그래서 구법 시기에도 같은 본문 요건으로 둔다. -/
def Direct (w : World) : Prop := w.conveyed = true ∧ SpouseOrLineal w.transferee

/-- 법 제44조 제2항: 양수일부터 3년 이내에 다시 양도했다.
날짜를 `YYYYMMDD`로 적으므로 3년 뒤 같은 날까지를 `+ 30000`으로 비교한다(2월 29일 양수는 하루 어긋날 수 있다). -/
def Within3y (w : World) : Prop :=
  w.firstTransferDate ≤ w.transferDate ∧ w.transferDate ≤ w.firstTransferDate + 30000

/-- 중간 양수자가 당초 양도자와 특수관계에 있다.
* 법 제44조 제2항, 영 제33조(특수관계인의 범위는 영 제26조 제4항 → 영 제12조의2 → 법 제2조 제10호로 옮겨 갔다),
  구 상속세법 제34조 제2항 "대통령령이 정하는 특수관계 있는 자". 범위 조문은 옮기지 않아 평가적 원시 술어
  `intermediaryRelated`로 받는다.
* [법리 acquaintance_at_transfer] 구 상속세법 시행령 제41조 제2항 제6호 "양도자의 친지"는 그 특수관계의 하나다(88누7132, 89누7382).
  그 특수관계는 과세원인 발생 당시에 있어야 하고 증명책임은 과세관청에 있다(88누7132).
  구 시행령 제41조 제2항의 다른 호는 판결문에 없어 따로 옮기지 않았다(`intermediaryRelated`로만 받는다).
  그래서 구법 사건에서 특수관계가 없다고 하려면 `¬ w.intermediaryRelated`와 `¬ w.closeAtTransfer`가 모두 있어야 한다. -/
def IntermediaryRelated (w : World) : Prop :=
  w.intermediaryRelated ∨ (OldAct w ∧ w.closeAtTransfer)

/-- 법 제44조 제2항 본문(법률 제5193호~): 특수관계인에게 양도한 재산을 그 양수자가 양수일부터 3년 이내에
당초 양도자의 배우자등에게 다시 양도했다.
[법리 old_relay_text] 구 상속세법 제34조 제2항도 같다: "대통령령이 정하는 특수관계 있는 자에게 양도한 재산을 그 특수관계 있는 자가
양수일로부터 3년 이내에 당초 양도자의 배우자 또는 직계존·비속에게 다시 양도한 경우"(86누836, 92누3175가 적은 조문).
여기서 말하는 특수관계 있는 자에 대한 "양도"에는 채무담보의 목적으로 소유권을 이전한 경우가 들지 않는다(86누836). -/
def Relay (w : World) : Prop :=
  IntermediaryRelated w ∧ SpouseOrLineal w.transferee ∧ Within3y w ∧ ¬ w.securityTransfer

/-- 제44조(구 상속세법 제34조 제1항)의 본문 요건을 갖췄다: 증여로 추정된다(구법: 증여한 것으로 본다).
양도 자체를 부정하는 법리(`NoTransfer`)와 적용 제외(`Excluded44`)는 여기에 넣지 않는다. -/
def Presumed44 (w : World) : Prop := Direct w ∨ Relay w

/-! ## 양도 자체를 부정하는 법리 -/

/-- [법리 rescission_before_assessment] 과세관청이 부과처분을 하기 전에 양도계약이 해제되고 그 해제에 의한 말소등기가 되었으면
구 상속세법 제34조 제1항이 말하는 양도는 처음부터 없었던 것이 된다(88누10916, 87누561).
판결이 구 상속세법에 관하여 말한 법리라 구법 시기에만 쓴다. 1993. 12. 31. 개정된 구 상속세법 제29조의2 제4항이 합의해제한 증여의 반환을 6월 안으로
제한했고, 그 뒤의 해제에는 이 법리가 그대로 통하지 않는다(97누1884). 그래서 1994. 1. 1. 전에 말소된 때로 좁혔다. -/
def RescindedBefore (w : World) : Prop :=
  OldAct w ∧ w.rescinded = true ∧ w.cancelDate < w.assessDate ∧ w.cancelDate < 19940101

/-- [법리 self_dealing] 친권자가 미성년 자녀의 재산을 자기 앞으로 옮기는 행위는 민법 제921조 제1항의 이해상반행위다(2010두27189, 92다54524).
자녀의 지분이 명의신탁약정에 따라 제3자 앞으로 이전등기되어 있었어도 그 물권변동은 무효라(부동산 실권리자명의 등기에 관한 법률
제4조 제2항 본문, 1995. 7. 1. 시행) 지분은 그대로 자녀의 것이다. -/
def ParentTookChildShare (w : World) : Prop :=
  w.parentTookChildShare = some true ∧ ∃ d, w.childShareTrustedOn = some d ∧ 19950701 ≤ d

/-- [법리 self_dealing] 친권자가 미성년 자녀와 이해상반되는 행위를 특별대리인에 의하지 않고 하면, 본인의 추인 같은 특별한 사정이
없는 한 그 행위는 무효다(민법 제921조 제1항. 2010두27189, 63다547, 92다54524). -/
def SelfDealingVoid (w : World) : Prop :=
  (w.conflictAct ∨ ParentTookChildShare w) ∧ w.specialAgent = false ∧ ¬ w.wardRatified

/-- [법리 double_registration] 같은 부동산에 명의인을 달리해 소유권보존등기가 중복되면, 먼저 된 등기가 원인무효가 아닌 한 뒤에 된
보존등기는 무효이고 그에 터잡은 이전등기의 효력도 보존등기의 선후로 정한다(87다카2961 전원합의체, 97다34693). 먼저 된 등기가 건물을
신축해 소유권을 취득한 사람의 것이면 원인무효가 아니다. -/
def DoubleRegistrationVoid (w : World) : Prop :=
  ∃ a b, w.builderRegOn = some a ∧ w.transferorRegOn = some b ∧ a < b ∧ w.onTransferorReg = some true

/-- [법리 void_cause] 원인행위가 부존재·무효이면 소유권 이전의 효력이 처음부터 없어 증여세의 과세대상이 아니다
(2010두27189, 98두2164, 91누10404). [법리 void_registration] 무효인 등기에 터잡은 이전등기로는 양도가 있었다고 볼 수 없다(87누95). -/
def Void (w : World) : Prop := w.transferVoid ∨ DoubleRegistrationVoid w ∨ SelfDealingVoid w

/-- [법리 trust_return] 명의신탁을 해지하고 소유 명의를 환원받은 것은 구 상속세법 제34조 제1항의 재산의 양도가 아니다
(92누10784, 89누411, 87누95). 양수인이 자기 자금으로 마련한 재산이나 그 취득 권리를 양도인 이름으로 해 두었다가
되돌렸다는 사실이 인정되면 환원이다. 판결이 구 상속세법에 관하여 말한 법리라 구법 시기에만 쓴다. -/
def TrustReturned (w : World) : Prop :=
  OldAct w ∧ (w.trustReturn ∨
    (w.transfereeFunded = some true ∧ w.trustedToTransferor = some true ∧ w.trustEnded = some true))

/-- 판례 법리상 배우자등에 대한 재산의 양도가 없다(추정·의제의 대상이 없다). -/
def NoTransfer (w : World) : Prop := RescindedBefore w ∨ Void w ∨ TrustReturned w

/-! ## 제44조 제3항, 시행령 제33조: 적용 제외 -/

/-- 법 제44조 제3항 제1~4호(법률 제5193호~).
* 제1~3호: 경매, 파산, 공매.
* 제4호: 증권거래소(유가증권시장). 협회중개시장(코스닥시장)은 법률 제6301호(2001. 1. 1. 이후 증여분),
  다자간매매체결회사는 법률 제21219호(부칙 제3조: 2026. 1. 1. 이후 양도분)부터.
* 제4호 단서(법률 제5582호, 1999. 1. 1. 이후 증여분): 시간외대량매매는 제외 사유가 아니다(영 제33조 제2항).
  그 전에는 거래소를 통한 처분으로서 제외 사유였다.
구 상속세법 제34조 제3항 제1~4호는 원문이 없고 판결문에 없어 옮기지 않았다. -/
def DisposalExempt (w : World) : Prop :=
  NewAct w ∧
  match w.disposal with
  | .auction | .bankruptcy | .publicSale | .exchange => True
  | .kosdaq => lawHas w 6301 ∧ 20010101 ≤ w.transferDate
  | .ats => lawHas w 21219 ∧ 20260101 ≤ w.transferDate
  | .offHours => lawLacks w 5582 ∨ w.transferDate < 19990101
  | .ordinary => False

/-- 법 제44조 제3항 제5호, 영 제33조 제3항(대통령령 제15193호 제33조 제1항, 문언은 그 뒤 같다):
대가를 받고 양도한 사실이 명백히 인정되는 경우.
* 제1호: 등기·등록을 요하는 재산을 서로 교환했다. 구 상속세법 시행령 제41조 제3항도 같다(89누4949가 적은 내용).
* 제2호·제3호: 신고·과세받은 소득, 상속·수증재산 또는 소유재산 처분대금으로 대가를 지급한 사실이 입증된다.
* [법리 deemed_rebuttable] 구 상속세법 제34조 제3항 제5호: 시행령의 교환 규정은 예시이고, 상당한 반대급여를 지급하고 양도된 사실이
  명백히 인정되면 증여로 보지 않는다(89누4949). -/
def ConsiderationShown (w : World) : Prop :=
  w.registeredExchange = true ∨
  (NewAct w ∧ ∃ s, w.considerationFrom = some s) ∨
  (OldAct w ∧ w.fairConsideration)

/-- 법 제44조 제2항 단서(법률 제7010호, 부칙 제9조: 2004. 1. 1. 이후 증여세를 결정하는 분부터):
당초 양도자와 양수자가 부담한 소득세 결정세액 합계가 증여 추정 시의 증여세액보다 크다.
제2항(특수관계인을 거친 재양도)의 추정만 막는 단서다. 두 금액 필드는 제2항 사건에서만 적는다. -/
def IncomeTaxExceeds (w : World) : Prop :=
  NewAct w ∧ lawHas w 7010 ∧ 20040101 ≤ w.assessDate ∧
  ∃ i g, w.incomeTaxSum = some i ∧ w.presumedGiftTax = some g ∧ g < i

/-- 제44조의 추정을 적용하지 않는 경우(제3항 각 호, 제2항 단서). -/
def Excluded44 (w : World) : Prop :=
  DisposalExempt w ∨ ConsiderationShown w ∨ IncomeTaxExceeds w

/-- 배우자등에게 양도했다는 이유로 제44조(구 상속세법 제34조)를 적용해 증여세를 과세할 수 있다: 본문 요건을 갖추었고, 양도 자체가
없었던 것이 아니며, 적용 제외에 들지 않는다. 금액·고지 같은 다른 요건은 보지 않는다. -/
def Taxable44 (w : World) : Prop := Presumed44 w ∧ ¬ NoTransfer w ∧ ¬ Excluded44 w

/-! ## 제45조, 시행령 제34조: 조문 -/

/-- 채무상환자금 추정이 있는 판이다(법률 제5582호로 제45조 제2항 신설, 1999. 1. 1. 이후 증여분). -/
def Law1999On (w : World) : Prop := lawHas w 5582 ∧ 19990101 ≤ w.fundDate

/-- 구 영 제34조 제1항 제4호(국세청장 기준 인정 금액)가 있는 판이다(대통령령 제15971호로 삭제, 1999. 1. 1. 이후 증여분부터 없다). -/
def ntsItemOn (w : World) : Bool :=
  match w.decreeBefore with
  | some n => decide (n ≤ 15971)
  | none => decide (w.fundDate < 19990101)

/-- 영 제34조 제1항 각 호에 따라 입증된 금액으로 세는 출처다. 제3호는 취득·상환에 직접 사용한 금액이어야 한다. -/
def Source.counts (w : World) (s : Source) : Bool :=
  match s.kind with
  | .reportedIncome | .reportedInheritanceGift => true
  | .disposalProceeds | .borrowing => s.directlyUsed
  | .ntsRecognized => ntsItemOn w
  | .other => false

/-- 영 제34조 제1항 각 호에 따라 입증된 금액의 합계액. -/
def provenSum (w : World) : Won :=
  ((w.sources.filter (Source.counts w)).map (·.amount)).foldl (· + ·) 0

/-- 법 제45조가 그 자금에 적용되는 판이다. 제1항(재산취득자금)은 법률 제5193호부터,
제2항(채무상환자금)은 법률 제5582호부터다. -/
def FundCovered (w : World) : Prop :=
  NewAct w ∧
  match w.fundKind with
  | .acquisition => True
  | .debtRepayment => Law1999On w

/-- 영 제34조 제1항 본문: 입증된 금액의 합계액이 취득재산의 가액(채무의 상환금액)에 미달한다.
법 제45조 제1항·제2항의 "대통령령이 정하는 경우"다. -/
def DecreeShortfall (w : World) : Prop :=
  FundCovered w ∧ ∃ a, w.fundAmount = some a ∧ provenSum w < a

/-- 영 제34조 제1항 본문에 해당하지 않는다: 입증된 금액의 합계액이 취득재산의 가액(상환금액) 이상이다. -/
def FullyProven (w : World) : Prop :=
  NewAct w ∧ ∃ a, w.fundAmount = some a ∧ a ≤ provenSum w

/-- 영 제34조 제1항 단서: 입증되지 않은 금액이 취득재산 가액(상환금액)의 20%와 2억원 중 적은 금액에 미달한다.
대통령령 제15509호(1997. 11. 10.) 전에는 10억원 초과분에 5%를 적용했으나, 10억원의 20%가 이미 2억원이어서
2억원 상한 때문에 결과가 같다. 그래서 버전을 가르지 않는다. -/
def SafeHarbor (w : World) : Prop :=
  NewAct w ∧ ∃ a, w.fundAmount = some a ∧
    (a - provenSum w) * 100 < a * 20 ∧ a - provenSum w < 200000000

/-- 법 제45조 제3항 전단(법률 제5582호 신설), 영 제34조 제2항: 10년 이내 취득·상환자금 합계가 대통령령이 정하는 금액 이하다.
그 금액은 3천만원(대통령령 제25195호, 2014. 2. 21. 이후 증여분은 5천만원) 이상으로서 국세청장이 정하는 금액이다.
"정하는 금액 이하"이면 제외하고 그 금액은 하한 이상이므로, 국세청장이 정한 금액이 판결문에 있으면 그것과 비교하고,
없으면 합계가 하한 이하일 때만 해당한다고 본다. -/
def BelowAmount (w : World) : Prop :=
  NewAct w ∧ Law1999On w ∧ ∃ t, w.tenYearTotal = some t ∧
    (t ≤ 30000000 ∨ (decreeHas w 25195 ∧ 20140221 ≤ w.fundDate ∧ t ≤ 50000000) ∨
      ∃ n, w.ntsAmount = some n ∧ t ≤ n)

/-- 법 제45조 제3항 후단(법률 제5582호 신설): 취득자금·상환자금의 출처에 관한 충분한 소명이 있다. -/
def ExplainedOut (w : World) : Prop := NewAct w ∧ Law1999On w ∧ w.sourceExplained

/-- 법 제45조·영 제34조에 따라 추정을 적용하지 않는다. -/
def FundOut (w : World) : Prop :=
  FullyProven w ∨ SafeHarbor w ∨ BelowAmount w ∨ ExplainedOut w

/-! ## 재산취득자금의 증여추정: 판례 법리 -/

/-- 취득자에게 일정한 직업이 없고 소득이 없었다, 또는 일정한 직업이 없고 재산이 없었다. 법리는 이런 사람을 "일정한 직업 또는 소득이 없는
사람"(2008두20598), "특별한 직업이나 재산이 없는 사람"(96누1900, 90누6071), "일정한 직업이나 재산이 없는 사람"(2004두8958)이라고
부른다. 직업과 소득(재산)이 모두 없는 때만 사실에서 끌어내므로 "또는"을 어느 쪽으로 읽어도 같다. -/
def NoJobNoMeans (w : World) : Prop :=
  w.regularJob = some false ∧ (w.hasIncome = some false ∨ w.hasAssets = some false)

/-- [법리 fund_presumption] 재산취득자금을 증여받은 것으로 추정한다(90누6071·94누14308을 인용한 96누1900, 2004두8958, 2008두20598. 91누6115).
* [법리 own_means] 일정한 직업과 상당한 재력·소득이 있는 사람은 자금 출처를 일일이 대지 못해도 증여받았다고 추정할 수 없다
  (86누340, 89누3168, 90누738, 95누10969, 96누1900, 2008두20598).
* 일정한 직업·소득이 없는 사람이 납득할 만한 자금출처를 대지 못하고, 직계존속이나 배우자 등에게 증여할 만한 재력이 있으면
  그 재력 있는 자로부터 증여받았다고 추정한다(96누1900, 2004두8958).
* [법리 donor_wealth_burden] 증여자에게 재력이 있다는 점은 과세관청이 증명해야 하고, 법률 제7010호 개정("다른 자로부터" 삭제) 뒤에도
  같다(2008두20598).

구 상속세법 시기에는 조문상 추정 규정 없이(참조조문은 제29조의2) 이 법리로 판단했고, 상속세 및 증여세법 제45조가
적용되는 사건에서도 법원은 같은 법리를 썼다(2004두8958, 2008두20598). 영 제34조 제1항의 금액 요건(`DecreeShortfall`)과
이 법리의 "납득할 만한 출처 입증"이 어떤 관계인지는 이 영역 판결문이 말하지 않아 서로 잇지 않았다.
추정은 자금을 빌렸다는 등의 반증으로 깨질 수 있고, 그 반증이 있었는지는 `sourceExplained`가 담는다. -/
def FundPresumed (w : World) : Prop :=
  (NoJobNoMeans w ∨ ¬ w.ownMeans) ∧ ¬ w.sourceExplained ∧ w.donorWealth

/-- 재산취득자금의 증여를 이유로 과세할 수 있다: 증여가 추정되거나, 증여받은 사실이 증거로 인정된다.
증여 사실은 과세관청이 증명할 사항이다(90누6071, 96누1900). 금액·고지 같은 다른 요건은 보지 않는다. -/
def FundTaxable (w : World) : Prop := FundPresumed w ∨ w.giftProven

/-! ## 규칙에 관한 일반 정리 -/

/-- 일정한 직업이 있고 상당한 재력·소득이 있으면 추정하지 않는다. -/
theorem not_fundPresumed_of_ownMeans (w : World) (hj : w.regularJob = some true) (h : w.ownMeans) :
    ¬ FundPresumed w := by
  rintro ⟨h₁ | h₁, -, -⟩
  · exact absurd (hj.symm.trans h₁.1) (by decide)
  · exact h₁ h

/-- 자금 출처가 소명되면 추정하지 않는다. -/
theorem not_fundPresumed_of_explained (w : World) (h : w.sourceExplained) : ¬ FundPresumed w :=
  fun p => p.2.1 h

/-- 증여자의 재력이 증명되지 않으면 추정하지 않는다. -/
theorem not_fundPresumed_of_no_donorWealth (w : World) (h : ¬ w.donorWealth) : ¬ FundPresumed w :=
  fun p => h p.2.2

/-- 세 요건을 모두 갖추면 추정한다. -/
theorem fundPresumed_intro (w : World) (h₁ : NoJobNoMeans w ∨ ¬ w.ownMeans) (h₂ : ¬ w.sourceExplained)
    (h₃ : w.donorWealth) : FundPresumed w := ⟨h₁, h₂, h₃⟩

/-- 양수인이 배우자도 직계존비속도 아니면 제44조의 본문 요건이 없다. -/
theorem not_presumed44_of_other (w : World) (h : w.transferee = .other) : ¬ Presumed44 w := by
  intro p
  cases p with
  | inl d => have := d.2; simp [h, SpouseOrLineal] at this
  | inr r => have := r.2.1; simp [h, SpouseOrLineal] at this

/-- 부과처분 전에 해제를 원인으로 말소등기가 되었으면 양도가 없다(구법 시기). -/
theorem noTransfer_of_rescinded (w : World) (ho : w.statute = .inheritanceTaxAct)
    (hr : w.rescinded = true) (hd : w.cancelDate < w.assessDate) (h94 : w.cancelDate < 19940101) : NoTransfer w :=
  Or.inl ⟨ho, hr, hd, h94⟩

/-- 원인행위가 무효이면 양도가 없다. -/
theorem noTransfer_of_void (w : World) (h : Void w) : NoTransfer w := Or.inr (Or.inl h)

/-- 명의신탁 해지로 명의를 환원한 것이면 양도가 없다(구법 시기). -/
theorem noTransfer_of_trustReturn (w : World) (ho : w.statute = .inheritanceTaxAct)
    (h : w.trustReturn) : NoTransfer w := Or.inr (Or.inr ⟨ho, Or.inl h⟩)

/-- 양도가 없었으면 제44조(구 상속세법 제34조)로 과세할 수 없다. -/
theorem not_taxable44_of_noTransfer (w : World) (h : NoTransfer w) : ¬ Taxable44 w := fun t => t.2.1 h

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  statute := .inheritanceGiftTaxAct
  lawBefore := none
  decreeBefore := none
  transferee := .other
  conveyed := false
  transferDate := 20000101
  firstTransferDate := 20000101
  rescinded := false
  cancelDate := 20000101
  builderRegOn := none
  transferorRegOn := none
  onTransferorReg := none
  transfereeFunded := none
  trustedToTransferor := none
  trustEnded := none
  childShareTrustedOn := none
  parentTookChildShare := none
  assessDate := 20000101
  specialAgent := false
  disposal := .ordinary
  registeredExchange := false
  considerationFrom := none
  incomeTaxSum := none
  presumedGiftTax := none
  fundKind := .acquisition
  fundDate := 20000101
  regularJob := none
  hasIncome := none
  hasAssets := none
  fundAmount := none
  sources := []
  tenYearTotal := none
  ntsAmount := none
  transferVoid := False
  conflictAct := False
  wardRatified := False
  trustReturn := False
  fairConsideration := False
  intermediaryRelated := False
  closeAtTransfer := False
  securityTransfer := False
  ownMeans := False
  sourceExplained := False
  donorWealth := False
  giftProven := False

/-! ## 금액 규칙의 점검(영 제34조 제1항) -/

/-- 취득가액 5억원, 입증 4억 1원: 미입증액이 1억원(20%)에 미달하므로 단서에 해당한다. -/
example : SafeHarbor
    { World.base with
      fundAmount := some 500000000
      sources := [{ kind := .reportedIncome, amount := 400000001, directlyUsed := false }] } := by
  refine ⟨rfl, 500000000, rfl, ?_, ?_⟩ <;> decide

/-- 취득가액 5억원, 입증 4억원: 본문에 해당하고 단서에는 해당하지 않는다. -/
example : DecreeShortfall
    { World.base with
      fundAmount := some 500000000
      sources := [{ kind := .reportedIncome, amount := 400000000, directlyUsed := false }] } := by
  refine ⟨⟨rfl, trivial⟩, 500000000, rfl, ?_⟩; decide

/-- 직접 사용하지 않은 차입금은 입증된 금액으로 세지 않는다. -/
example : provenSum
    { World.base with
      sources := [{ kind := .borrowing, amount := 100, directlyUsed := false },
                  { kind := .disposalProceeds, amount := 30, directlyUsed := true }] } = 30 := by decide

end VJK.Gift.Presumption
