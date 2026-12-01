Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.162.37
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136597;
	b=H2cYGHVQEzufEJ0dp+oBRNKZDWKkqhwsDCx3QnaM6lcdST8F83GXAgxMkxgu1AQs3KWR
	 pnXl767Tq1gp4G96R7iByMzufje4rlyFZ94IPNXJl79Avovo7BHW9Ll47R4DilryY6nf3
	 oV/t0KpTkKHwuzCnu79tXk7y6bJyqPDp2c7mHRoksAWdfA0M4A2W48fgvus1FLV76h348
	 L0mKSqAkFA7uGP2J8hOCY+HZetJPJYMIwAnnNLW49VGikHc2zfvRGiiqBWVAV9U/xEjEK
	 nQjYf0eIM0JLQI6JRBUg0FbAYIfkKSxBPR3cCFWfthyWx1NntTgVkB4CC0USM1ikLlg==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136597;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:
	 Message-ID:Date:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:NoDisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+LoonNp7luNoP4MR7Q4bGfNkP6vvPQYyMlUogtujq0k=;
	b=2LzfVkCINyr69uq8In8FUIazcbv0i8B0Wyi0XSkBnr0eJa3Z4OCvfDUsFt0O6denStry
	 v/9KDdHnLNToh0vzFZs/EzuUyMyG+lrIyK3J+fggF4ZasMSbEj4SKnJc+/xRaOPsKkO2h
	 VLOKIribN/JayoSe9tx6F+nVmSmspi4VEDytd1c0piFrKx9Igo7G/VZ4W39lvlPgeCtQs
	 T3tCVUVHBG2MYRI1Nag1frwj/1ptlsNdad5c5wm3tJNWCr7usHIoB0smjrdj1CRC1Rw+v
	 tkXqB7Lk51aS+DDQuLkBRteYFDW9FKzgn+mBeUiLpWV0crMQfLpj6yHbwdSCeje14xA==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=VDDgkWTC;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=VDDgkWTC;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.162.37
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013037.outbound.protection.outlook.com [40.107.162.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE1D606A331;
	Tue,  1 Dec 2026 14:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE1D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=VDDgkWTC;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=VDDgkWTC
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=SFUKvGgcdwom1+6LeBaSIVtli3Z+apqZ4OM5qEr+vKQgD/3S6A9n/qOEfcME1lq3/pCNOjEW7MhQ6bBMMEfn9XM9prvwPTfzp25bsKQX1ZD9wj2999pspg34oT9I9DQGvf5URYSaRwkN4f+kSv1oopFfNbEFWz6X8KEhyNu+MGHZjp4pIrGzslziTRjaJxCxXhyQJWrJodm2nGUVQXzBsT3gejBFTqAV2O7aMHm+5eguhNRC+e3vW/8uOCdVTGGg48makSNxOh6zzn1DN7dqYgKl7+7208hACmA8ZQVb0j6xiYYNU2FM/5Zmk/NyOOzoG51LncCOziC3WwCmWIU7Ow==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+LoonNp7luNoP4MR7Q4bGfNkP6vvPQYyMlUogtujq0k=;
 b=Di/9CeLLC/K3XA07Pp48xvNvDnjCH7CrpYiaQyXTxUL7t5TmWCdKxmjhwLqwR057REJUHUTbcneHhWZRcWR9CaWuGN/hqjvcsMX6MIAyZY2zYqk1WLWWKfxyM4WWGL58Y6aE40f6v9kV+M6DQWt5NaGtgpVdy+xWL0f/OQovkfl8LOzCmGU/I5oyi1a72bxtIlAb88owGLfDADy3Gk3RfimIE+ZKZGxHWx0vOmACIVIXOKtIcYIu34CAzR1rLFjgHAvBjCU2FCxa8hbBCJUUpnHDU21IQ3XsqUQF0ITuZXteQP2LQy8AAW37iJHHWTSVrAs7ieLyZ4DHGesZOuFfQw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=intel.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+LoonNp7luNoP4MR7Q4bGfNkP6vvPQYyMlUogtujq0k=;
 b=VDDgkWTCVUJ4R3MCPHLY2E5Wapf6wweL3kfjpskX+guchNehfB5aw3nS94BS7JEeUNbR/546PRcnjiuNsDyvVv88UTjB3gD4o4Eb07d/q2QM7lz2aGm96QyeN2NEulgm9evUzlzzOFZTLvA6A3W/sSJwnB8bxSM37BoNCGo8cVI=
Received: from DU2P250CA0020.EURP250.PROD.OUTLOOK.COM (2603:10a6:10:231::25)
 by CPH1PF9C711F6FD.eurprd08.prod.outlook.com (2603:10a6:388::50f) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:49:52 +0000
Received: from DB1PEPF000509F8.eurprd02.prod.outlook.com
 (2603:10a6:10:231:cafe::7) by DU2P250CA0020.outlook.office365.com
 (2603:10a6:10:231::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 14:49:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509F8.mail.protection.outlook.com (10.167.242.154) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 14:49:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qv+XfUhnsJ+mt/y2kRY4XXYpEddOA6kU4OhbfixkULomnAaFCRv6h0Y35LzgTV452Vki9ixU6uFmeWVOUOxOxcQ8w8SLuPjaUogEJplnhGz8C5zckfEad+JkL2+CzRaytbQ58A4F3XsVtBKuumpq02psJZVRGYjbRvpPcOXQFsN3dlxQwuzL7KPEg+zIH8QfHyAWvNB4JXiDilO3cePdLDpZY0go+M7DrdmJQIkb+SohR4nHu5Rn+ljwII6/tthcPYXgvL8bEohxtv4hOBUSdAJs4xaRo4goYG8wudYpuk3iG8xxg3yM64nHWgOfGC3Y1UQlKBP50pDFkf5Y9MyOow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+LoonNp7luNoP4MR7Q4bGfNkP6vvPQYyMlUogtujq0k=;
 b=HsakiMcmnUkDbu7aWvDudgsviWetoHCCmqS/6G56YJtHuDjgITtbtH0VlvHV3yqedKWCktguvo2vBqX1uMDoZvIuSu7D/i2caD4lM5a6yq/mCaM/vGOhisa37p256Dh5CUthOMQq0EGjAo6dYoZit2+rjFSZU5wDdxRQ8oGLXT6wnhEkmcAcGKVXHU6lIoHcwL/Xsif2N3tlZhRB4jy/iYOPZH8G7BsiDlBNw0FcxqV3kSaFM9V5DJ3IfVY9/QMP/ugOtejVwGgKZ+ypnn+K2d64urX0c2+b+Rw40sAlKnfWhVh8dBgEdjKfyFDrcQJRdmb9JoBEi7EuyW8skVBXLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+LoonNp7luNoP4MR7Q4bGfNkP6vvPQYyMlUogtujq0k=;
 b=VDDgkWTCVUJ4R3MCPHLY2E5Wapf6wweL3kfjpskX+guchNehfB5aw3nS94BS7JEeUNbR/546PRcnjiuNsDyvVv88UTjB3gD4o4Eb07d/q2QM7lz2aGm96QyeN2NEulgm9evUzlzzOFZTLvA6A3W/sSJwnB8bxSM37BoNCGo8cVI=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from PAWPR08MB9829.eurprd08.prod.outlook.com (2603:10a6:102:2e6::10)
 by DU0PR08MB10328.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 1 Dec
 2026 14:49:16 +0000
Received: from PAWPR08MB9829.eurprd08.prod.outlook.com
 ([fe80::5cca:dab9:827e:c7bc]) by PAWPR08MB9829.eurprd08.prod.outlook.com
 ([fe80::5cca:dab9:827e:c7bc%6]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 14:49:16 +0000
Message-ID: <5cf9c223-772c-425c-b7dc-aec581856740@arm.com>
Date: Tue, 1 Dec 2026 08:49:12 -0600
User-Agent: Mozilla Thunderbird
From: Bill Roberts <bill.roberts@arm.com>
Subject: Re: [PATCH RESEND v2 1/2] arch/x86: handle ARCH_SHSTK_ENABLE
 explicitly
To: Dave Hansen <dave.hansen@intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 Ingo Molnar <mingo@redhat.com>, rick.p.edgecombe@intel.com,
 Shuah Khan <shuah@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261102181708.29178-1-bill.roberts@arm.com>
 <1c79db97-6951-4ba0-b76b-2d232a735f6c@intel.com>
Content-Language: en-US
In-Reply-To: <1c79db97-6951-4ba0-b76b-2d232a735f6c@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA9PR10CA0004.namprd10.prod.outlook.com
 (2603:10b6:806:a7::9) To PAWPR08MB9829.eurprd08.prod.outlook.com
 (2603:10a6:102:2e6::10)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	PAWPR08MB9829:EE_|DU0PR08MB10328:EE_|DB1PEPF000509F8:EE_|CPH1PF9C711F6FD:EE_
client-request-id: e78f4980-1936-4bae-bfb3-9d56929c7455
request-id: e6012a61-7570-4461-120d-08df4fba45c0
X-MS-Office365-Filtering-Correlation-Id: e4b81fa4-de6a-46a9-bd2b-08df4fba5b3d
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|18002099003|11063799006|4143699003|22082099003;
X-Microsoft-Antispam-Message-Info-Original:
 VMJLpe7NGOB5OcnXD8lPwxYpHE9hMm1fg9zDQCZC9+8UyGcvUZVyGmTZeuxeWBFb94TbomJ1hctvkhe56xRl0V0EUXu1uLlLnK/ukCzfJTVMHN1hBmOewHDrcXHsPl/XBChaszPcDoU5G4+pB5gC5BQ3ecF79/sg6d4vaaLzxiEhhB/nLKvIFNFaW1fwud7su3B1SMvE3UC51/6dCwF9CFYKvoWBsgXBYqkEG3nH/+8tqvWpvkBEGttLfrqS1gtzYofJb72ugx7nWMvJPgmg0ZaZniUS+cSr7BYj+bJuMfwtGB1obEp7fWnMoLVC7Aaqc1K4zAiJzKRinjgcuuuHYArkM6PEPDSnfupA6jbYi7K7e1vyAeCNdzsq4kC/pc+A6nYnyzacVImJh+hxz4lt4tT32hgVEBNlMLlqaXNbZt8GGvqJpAFHRyeaT49U1oOKBhIP2lU3Ho9GQQcw+nn8cYpA0u0mhllS5R8ztVdGQMrvDebOU3elCPCvjV+HbeuMIY5qcGiIDSyO9Ut8HSvofCNnTkq/Hj1MdLOHNBG763fDeRWFj5s5EaCGXIzjgrgNlCO70fSrMCm8PH1FouTxtvRySMpqJFTm1ejGcIZm3z21tVf9US+7hAmIPSKy4AbdvRHOcKhJgr9BMeH1ofrndP0Uzt+q7Sq+C/SW8G4Lvqk=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(18002099003)(11063799006)(4143699003)(22082099003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 NG2zvc53M5EmeEhspGhmeXwZRbO5RC0xByKFmlA0COVAlmv6UFALvL6MB4G+hY712hJfnzdW+mQEpvwuADFd44Di7mhpEsD6Jsf7UBz0loZjeC9MZhF/hvXtAY7M0uNHOIoB9Am3GEHpFAOogJEcSlXwdp/rO5AhKJZp0IJ3+eDY9h8XPP2ppsY3ihEDpXCeWiBSoSp4S2LQn0JBsr4G/GxOVY5ixczFUqqf3qeFyX1NWQcQMqCzRLxS1tR/0QmXsjmRgQZdFv9svGt91V7nLhUV+A6pySwlxdIvR/V0ZoOVfXVU8Dy8oALEDuxyH9AU3cu2N5tCe50LdtjhTBVpgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB10328
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB1PEPF000509F8.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	e6012a61-7570-4461-120d-08df4fba45c0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|14060799003|23010399003|82310400026|376014|1800799024|7416014|35042699022|36860700016|4143699003|22082099003|18002099003|10067099003|56012099006|11063799006|261026140227099003|261026121527099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	K2Pm/PfBOPbICXKjmFooDO0ErRvvrvvDdbcTSWhhGAWshxvit/hSMcikDaELOmUrYzhseGHvSLuEZzAhC4MYqKdyulLSxW4+shkYyyXdgN3/iL9BwqM7wqyo6UkMdz8Hq6eg4uKO2IF47KDHUuoBhcH0k5KNtVUgsF6CgL6ZYfrXUxmE+wAgMFdC7HFQ27V3yE3MXujnDFxQvQ0ZRwsTh3zq5VVSwhH0RMU7QqcLjrcA8bOAyCLbH/4TNDQaPe91tode6v1SSX7XC2WmMY7jzCQh48JEdOdTki+FW9sCH16F6592rVQqSC1OcrsSNhUUiElrXk4rkIZXcqkV4uLzeICwirU/qYcbz8aTewwKu26zNrrr22xh0eyJcFKcfoMS9U++agd9evNxD5EhEkNzx6UR/RlyrHUDK006ZWB7EroRSkwcjtDd4YmDPtwjexyZgd7gxgqCK2/X6cMxDugCPit8Zjn7OHDclpMO2M35mlH8Y0ORXTS5crMGgpeBhfJKEfkVXSF6LvMca2MQEOFTh3Z209aTRbJ0wcgZSyYGiSHLF23VmhzUYelvEDy0U3o9tpCUnMKVhXUfvGATilyzqKV/y1PtUtbywmLMfrY5q4Qlbru0N4FtNemOsJ+Wndj9D4MGK6tmJVORUGLH5YsfijBDpCTHRwaq/5dc10nwjlmV481JVeF/FuAU0ITKpyWGBQUZN9cGD4p5xCkLOKIOBQ==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(14060799003)(23010399003)(82310400026)(376014)(1800799024)(7416014)(35042699022)(36860700016)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cN3fHG3eDxCBKpzp/VRNHOpro6WQWnf9jemZoRwWTmt7TXswowLSY/mf0rhj76PR/mqPFdNFb9VwMWZBW26hU2+Er+SjR8e9sgLRm4dYPqY0mGj3PRZ4EtEPD6rVbYgDfRpn4xRlRqJG24KTgT0RNVtyAuaAoTbreowEv/O9UAOjcPiSmmSQ4O930zpZzBYHE9onRQxvq8mh7jtPi7D0Bxp1mfEbci5Hw0WsnYvEADrrX2CTy83RYyWF6YQIBi7TYkVSBBUDwce/DsNG3CrIgEE83i9b+4dT/yu6a7wxaDrIOfcEvXRVWeaT8PanxWQTY/FKAOQBd9GaWyjWI7RihVYJiA65RsyN/g1dIyAf6iPoyA/hN7tygjFzRBPmjFXgFhjD0JjX0CPiwQHsWaDaD/S8DWk0izy6HqYY5ynLqHXgZwoLIPbXAb4TpTWvN0zf
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:49:52.2151
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e4b81fa4-de6a-46a9-bd2b-08df4fba5b3d
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F8.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPH1PF9C711F6FD


On 11/30/26 5:09 PM, Dave Hansen wrote:
> While I applaud the restraint in just having an LLM write the changelog,
> I had a really hard time reading this. How does this (LLM-assisted)
> version look? It feels more readable to me.
>
> --
>
> x86/shstk: Don't treat ARCH_SHSTK_UNLOCK as ARCH_SHSTK_ENABLE
>
> On x86, normal arch_prctl() syscalls and ptrace() callers share
> shstk_prctl() to control user shadow stack. It identifies ptrace()
> callers by 'task != current'.
>
> ARCH_SHSTK_UNLOCK is only meant for ptrace() callers. Normal syscall
> callers should never use it. If they do, they accidentally get
> ARCH_SHSTK_ENABLE behavior.
>
> This happens because ARCH_SHSTK_UNLOCK is handled only in the ptrace
> case. In the 'task == current' case, shstk_prctl() handles the other
> options and assumes that any remaining one is ARCH_SHSTK_ENABLE, so
> ARCH_SHSTK_UNLOCK falls through to the enable path.
>
> This is surprising behavior, but does not give userspace any control
> that it doesn't already have.
>
> Check for ARCH_SHSTK_ENABLE explicitly and return -EINVAL for any
> unhandled option.
LGTM. Is there any other feedback to address and do we want to handle 
this as a new patch or just amend the commit log when it's applied?

I am good with either.
