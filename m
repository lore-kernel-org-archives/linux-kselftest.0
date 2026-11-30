Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796074432;
	b=mmNhZlVIDpa3nsJHeC+NzF1unXdFdmJK5C34R+28js3ct5Dr5uslxZZUMeFOc30LDK5v
	 ajanU2RabEUI5sce5ysgvKLID8Kva19ZRa0o9Vh7XWdwMjpNtXEpyUeq8u8eeilWD0dsq
	 lqT/1jQj9oVWJ+KEZ+1/o6MFxM/ecye5Ge5wx5SXUh/U7d+1X/SMzX/oza8GCyhfL1766
	 kmJEB5+ZdjWS9YcwPSfEkAjYKVFQCZ1nd9iW32FyZqXKLe1vd6mWX+At8BDHQ3aE9+ttV
	 Pxz1wDgyUWcTpoSQDitTIxUPmrlNElTUe35SgCuq2X5B6mRK+INnmmmveKSj+OZ4FHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074432;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=3Vn//n6Eb6fGA61V+pxJ7BZh2kwAfBpQ8JjWKGlD9qE=;
	b=2RnXkwxylsXb6GsxgFl6VK1K26KdfQSq8FU8Y9soJTNDBa5Bx7I52Kek9QlB4Iyz/U8d
	 CdIxHl4qX4LbI2tD6R2h+dXO/EPr9LQFsKkr4UU7vVB0iNmGxxr6GJMOKOhTdOeh3Krxk
	 dMLWy+/kRmXiw+SBmCPyH5Zkt8Z8Sk275tGdbhvEwgk6LLlXsI43ysh07Cp/z5L+ota/t
	 V1oPBGCKxT7HprmKKrDszXNE9vluBMx2+hGO/b+qn/+pnmJf+4UVQk7zxQamlwFnXGd4F
	 wR2bTdNN6drYVeaMP1TseYNiBmSeOD5rUhnrdWU9qN3M//INci8vwhAC2vtUz/LVKHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="lukSY/VP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328C8606A320;
	Mon, 30 Nov 2026 21:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 328C8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lukSY/VP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796074432; x=1827610432;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=3Vn//n6Eb6fGA61V+pxJ7BZh2kwAfBpQ8JjWKGlD9qE=;
  b=lukSY/VPBxdRuRfv/mLSPET9BhRxyubOTffR1qgYHzhZ8QZFqVhLVeVF
   hb7IhDGnzd5WkhtNFN3GX/DSSN92T3F5xpOWUBPgusEcVovYpW3LCKsvP
   kc10PueuiPxdEfPMLYr8hw5duG5RIB3Pw0bBEcQF7qlGNmhTegz5VRxHH
   CirEKy7RXUCmrEIln8fUGqsJY9qn45sIxT8f/Hmxtpjxo9Ww56hgCLVZ+
   cUhCGAEGqazYeU3yPquxZJGfi2GNBOBeEtyNxLjLkwd2Xm0/CY6+nb4zZ
   15J45///3r7BpyFmoDtTaXd1Pj6byuraJACoEcDJsfU29riJLfqD1rCHZ
   w==;
X-CSE-ConnectionGUID: WO9ZaoU0QJ2fYY6oLSxfMw==
X-CSE-MsgGUID: 2mdh6KtVRdCPxNDFNomA7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4815948"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4815948"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 13:33:51 -0800
X-CSE-ConnectionGUID: /Lifc2ejSh2pmZmZMLkCkw==
X-CSE-MsgGUID: QJ+cqzOeTxe6BLlPl9q0mw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13459065"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 13:33:51 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 13:33:51 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 13:33:51 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.55) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 13:33:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gTKfrbgYmBBmdctRh76/PdiqT+D2eJDzZN84XKs8vF+bRt0LAXXOtCMH/4GE2guxEzMyN/4x22+y9rfZAhoWffkoIiHyGr0zavGQtLt9gX62uEgmUmS8XhPMiAD+M4WQD/ggxKqOut4+KPzCvNlQERfuBI4A0pbrvifHDbLorYgjgdRndY7tXqIOn7jGtPOdhpqijOqi4H7Y/z3wEfZEkXEI/25B7C9V/MIUGUESQmAlswDl1CNJkaJ6yrxITlxXaIVtjfHh5q9sdM7sbKXHLiTpc1IqNjQbI3eAoPvLBWfpb0iNzDpM3lJ7Zz/aCesT5ku+cVw+lm8HZCkLMOGmEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3Vn//n6Eb6fGA61V+pxJ7BZh2kwAfBpQ8JjWKGlD9qE=;
 b=Tgh728nyXhQiTV29yf5wok64At97t2XwsB8CeevmGdkCakfs9RlM3IToF7toWurDrat2Vg7mWd0FO5s4HMZCVKLtEZnDaJtPUxOozuOlItqn/mloSUSKRiAx1AkXsxiBt5OCANnsoHLfOTUZI6ochusPTzgNcwzCuJhXE7lqU/Lt7l5TsAF8q7rH0FrvVfhCQgENaWSw6M+2R0bF7wXo0ZXRerqS7zHvLL+dBu/0qtlwKNDO0nMoNt44VofcHnKbXxVRrwpXdnRGJDHfKbkmV8mi3MHGPMRlEan2igGd9slKdknv4o3IX9A/+QBhWb7GkF/VCv9XhIN5YZ3JztWCLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 (2603:10b6:806:518::11) by DS7PR11MB9452.namprd11.prod.outlook.com
 (2603:10b6:8:263::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 21:33:49 +0000
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2]) by SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 21:33:49 +0000
Message-ID: <29c62503-0214-4de4-b0b3-a0d0af082f53@intel.com>
Date: Mon, 30 Nov 2026 13:33:47 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/6] selftests/x86/amx: Test fpstate memory cleanup on
 exec()
To: <linux-kernel@vger.kernel.org>
CC: <x86@kernel.org>, <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <weiguixiong@bytedance.com>,
	<omermetekaya0@gmail.com>, Shuah Khan <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>
References: <20261130205143.1258369-1-chang.seok.bae@intel.com>
 <20261130205143.1258369-7-chang.seok.bae@intel.com>
Content-Language: en-US
From: "Chang S. Bae" <chang.seok.bae@intel.com>
In-Reply-To: <20261130205143.1258369-7-chang.seok.bae@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY5PR13CA0013.namprd13.prod.outlook.com
 (2603:10b6:a03:180::33) To SA3PR11MB819107.namprd11.prod.outlook.com
 (2603:10b6:806:518::11)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB819107:EE_|DS7PR11MB9452:EE_
X-MS-Office365-Filtering-Correlation-Id: b352d21a-ecec-4fbd-d263-08df4f299edf
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|4143699003|11063799006|18002099003|22082099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info: RALiyEIlPxy7n/IqfOk6U3F/B0Q10RDrL6pIznKXLnsUtI86tbC6yvObqNuu2RTahcHLckILtPWM6w+IiwAcFUIlk2fLQRDyy1rjmtEuLJJJpnLnezulVlqPl5UPt+mK6FIamEzm3weQ5asryc6ZOpYA3PIhFDkM5+AyLuyEjINP7cp8qYtM5aZPphyRiIk+YCIyG79I85a4hyx02fL+yMgURUNco1oXwZ5YWsj8G8rZx14C0h64kYS7op6hcSd/vFTGbVSOhfWE/+dkzfJJR7SE5QjXyTlTiy07AFs8Nvs+t81X/09a9Oq+UEPNjH0ItVhUJJtbz2kLIsJgqL8paAS3kP5u8x7eSp0M7sWZESC2Ti/i8YreJ5NS0slM46ACoAAw3Exw/C4lTrrvE5SKXpvrE+gA3PlJAqlm9fdce1f0fGRRgdlFK4srwjnHnUqjSU1kTBvRdVxxdbbk8flVUXdp8l3jRL0Sz2OY4erLdlxaFM1GI+ahTCByk1zZ0ChWfxJBG/rJUjDRINVey74Zw2PSrIUW1CGu21A6UH3kms/TtxpOiVGOlXc94rQAsjs9UUF3GmUHp4kGJw9lMb0/se1qxVWhXr39pCAEm4+9OwHgXxOoCdiWP2k1dl5QP27R
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB819107.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RE1WdHAxNUJaZzB3WXVKaTN0bjVkK2tUZ3RldVQzSFZUM3R0ckxtNHg4dTJV?=
 =?utf-8?B?bnFQeEJQRklub1ZHMW9vRTJ6aERlTnpQWWtXenkzdzRmSy9KbUtRUkp2R1cx?=
 =?utf-8?B?Y2xQbmxOZnVIeU82d1NsOXVvbVFFWnlvL0V2cXowVHhWb2FtL2krUTBxNVM4?=
 =?utf-8?B?dmtnbEJLYnNnckV3MktNdnlvclZmSFk5OUZwNGN3MlFMbDlVS1p5SjluM3Zh?=
 =?utf-8?B?YkZYWUNkRHZFZjFXdlNldEpGaVF0OVJxR1dhWVhYWk44ZXNRYlJnVWJBbmtD?=
 =?utf-8?B?Uk56VURQdndBQ1FLSVdVcUt3Qm5LNHFhanpyRVJmaWNnTmRDRHBkSkEwMmVw?=
 =?utf-8?B?cHpCT0Z5K1RIcm1xblg3N3pTSjFXb0hPZTdNOGN4enpwL01pY1RFaWgyOFRY?=
 =?utf-8?B?Zno3R0NoRFUwL0NYWmQ4cGlzOG1lTTNXSkR1QmovbTBVMnF6YjdyYkFpTEVI?=
 =?utf-8?B?OWdSY0dpSkQydk1iMC8zdml1VkJvcFU4Q0FtamVBSWRqK3JmVDk2Uyt3d2xE?=
 =?utf-8?B?YXQrT3ZyOFFiMWRVQi9Zdk1EVmZzZzRhaDN3bGdMdE53alZ0VXBuUGgvK085?=
 =?utf-8?B?L25ac3J5cEZwR294Q2JDMzFrYVgwSEpFYzZsM1VoY0NCSmpnMit2c003cGdK?=
 =?utf-8?B?NFJhY3VZbFVkSVFPR0xjUXN2TFMyOU5STG43N2trTHdsRk01VXdvUjREMG9W?=
 =?utf-8?B?eWFXNXZ3bWZGR2ZWQ0VGUE8rYlZ2SG9TREFXZmpERlgzNG4ySHQxa0RSc25a?=
 =?utf-8?B?cjNUQTg5Zk9qU2JOSTY1ZitLeDRiL2dIRExMNUFnVEJTaThweVNhUHkxYm91?=
 =?utf-8?B?bnBPSk9jc3BOemNiUzFwU29SNFJOcDA1K0c4UEQxb0NKSmtEdElkVXhLVXlC?=
 =?utf-8?B?MFExOUQ2WGpQaS90ZlIrTlQ1eWVzVmdtL1hPUGxWRkFrd001bytWN1ZkbDFs?=
 =?utf-8?B?aDhCT2FwUCsyK3h3RjMvZS85MnJlZzk1VHcwTzBUMTV0bVpJV1VGMTJiNE1H?=
 =?utf-8?B?VlF0bjQ2L0NhaVFSbnNZT2UwUDRwUGt4V0g3TU9oeXpnSWxJWjhPdkRQcTc1?=
 =?utf-8?B?ZDVpOWtOU2tNUklTcjZrWEJJY2Y3ZTAzWlpKK1ZmeEFwYTl2bEtzVzV2QmU2?=
 =?utf-8?B?dmMyRXZxMGVRK1hvdm5QZDZPNFEycHhRQ1BBT2w1M09FQjVBeEVXWDh5YjQ3?=
 =?utf-8?B?eDZCTlJWOUpoMnFYdHZKWDMrNDhNSWdobHRDdXBJWVpnSWNlSDd3Z1JKSHkv?=
 =?utf-8?B?VHlyNWwvQXZ2TFg5OWNKUEx4d0YxSTRvbXF3cjN5L1lpN1NWamo4dzJBbytw?=
 =?utf-8?B?d2NSYUJlWEtDY1RBSmI0Yi9hU1FtcDAzV0I4VEo3OUlEMkU1Uzh5UFN1Z1dK?=
 =?utf-8?B?d2xvYXhrWUNFb3pjOVZiNFY0cUxpSU1GTTlpMlNKM0JIbFpXOE1pSzZkSnds?=
 =?utf-8?B?aXdNTC9CbEwxSUNVYzg2MmM5emkrRkNWQzJ4b3laUHh3dk5nR1dUYW5XR3NT?=
 =?utf-8?B?d09PRW4xekpLYm1lRW9zUklpMFdheDBtOWZ4UHlrSkVLbXo3Ym9hNWhJZElD?=
 =?utf-8?B?YWJrbGtRZUJySjdPNHduSHhwQmpmUHlPNzJGNE9BakhtQlUzODlYTUQybDhs?=
 =?utf-8?B?VDdwYUFjN1RGdGcvUlcrNWd5Q2VJdlp5Z3Joa1M3MFBsTzloUlhhZXZyQ3Rz?=
 =?utf-8?B?NGprdVNjVHBqYzl4VjA1aHBwVlA3Wlg2N3pMdmpzVm15VkRJbEVyaUk0NU1x?=
 =?utf-8?B?eHpha3pWVUJPRjZrR04zMGU0ZFNkNFZkNng2L1VreGozQnZ3Y3RVbWQ1Z0p0?=
 =?utf-8?B?SlRFYXdJeUdFS1pFcStZTDFCODJjTkNIVVJlMmU3ZkhsZ0VjclJ1ZzNEaDlM?=
 =?utf-8?B?azY0dW1sS2t3YlVsZDQvR2RPV2N2WWVwaG5iVWVYUkk1OVNacmw3SzRiYnlq?=
 =?utf-8?B?emIxa3pKbVU1ZFF1STRkSlFwekhUaVJvZnpsZ1d5bjNyemNUMlp1dkQwWStj?=
 =?utf-8?B?MTdDL3B2dmxsSmE5YVh3QzUyMnRoVHB0bkVlQmlna3c0Q2ZITlVuZHJOaUlr?=
 =?utf-8?B?UE9hbTJpS0hoMWF0dUFwbFEyRks5VUFDNnZuSXphYjlreTdmZ3ZKcVdzdVZ0?=
 =?utf-8?B?dUVnRGpCSWs5RDlya0FHWk5FWDcySDBYMFhublBBSXBqeEduVFhRYnpVMTZV?=
 =?utf-8?B?cnBPOWlKSlAxR1pIVjZZdXlqa25tcEwrMVdpalFvYmdYRlhnb3hYSTJDL285?=
 =?utf-8?B?YlZiSEVHUE05REsyZmZMSlp4eXVlY2c2SERJOFhzTENWaWZYcHlWOEIrWlZa?=
 =?utf-8?B?S3JFWTl0eTcwaHg4SGUwZnNxYTFyK2JxTmpYRWxJQmNVaTl4OUR3UT09?=
X-Exchange-RoutingPolicyChecked: VucyeYWBP4LSsnCWr4z9+lKAWMvhUmD05nSokvqEbpaJUy3QAt/9moCYF2S7byZGQ6bYaZmIVTUvGtn/ZoQMTZxpkDjq+DnH+GRquPuPofevMVhredUqR+3OlDtwOBZJyL7Rxj+oD3eZ2T+c0m3kN5NOhyIPQuVm5uOXHef+J9lHrPBGnKxFxFmN/DYVd9DpQCGS4hhvm/GdSXvrbXwsV6k5DAr2UW06Z+A7PkGgZiu9qJs+Cz62HPK0P+LxayrdermBZAmWHyuj/wFg2hsMwNiD55w7CC3eKBmj82R2sJuGBPfaAwK3zWoFfTQ0TBdU66HaP9pViw5xOpzNG7FYhA==
X-MS-Exchange-CrossTenant-Network-Message-Id: b352d21a-ecec-4fbd-d263-08df4f299edf
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB819107.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 21:33:48.9633
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zE9XcEq5asg5HptRkLq9gP4WuNzzJ/3sGSVjyC/lUbMELHFykSQCbhrRwxAaThKs21VrZdJ8h0AOHZscK7e8QsddiyfdPtxXlG/8xdeBsZE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB9452
X-OriginatorOrg: intel.com

On 11/30/2026 12:51 PM, Chang S. Bae wrote:
> 
> Cc: kselftest@vger.kernel.org
Sorry for the typo -- adding linux-kselftest@vger.kernel.org.

The original posting is this:
  
https://lore.kernel.org/lkml/20261130205143.1258369-7-chang.seok.bae@intel.com
