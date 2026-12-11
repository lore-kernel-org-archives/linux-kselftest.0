Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796992523;
	b=B4zOzUFJ11gFmBwPaSiKq/qwTrvSdcBkDfxSfw7s/zXeiSCi5oqeR9MmCzQUcRbdybWp
	 xxDmFjDMLem1bwtmFFGZZTzL00uXl+oyjCjOEDhZkh1DNC6CrcwF9pDtTWt9fQo02ZVom
	 5r2YVfaibMAVKbp8RqXuoENrrZVnFETcbb5UsozJ2GBa6wYVt8LqQljXcOIBasDK7DNLx
	 pUMqQ+DXzWs5vDzLlrciPnuRRw3oVd1Id0L/vFo3jKBOR1eMd1aFIGLAzUhdOVmJfgotl
	 mKwKd1t2ppz7NiCGeRekmGvu10HpgnUABZzK3WGcSohz034noAGG7zUfV8g0lx73N2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992523;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=Re95WwLsAjOXDLLkmgPUhUjsF5kcWArP2vXcBoZVR04=;
	b=IjdfAEgFGIn9NnAfIA2u3p6mFvTuA4te+RDrlLE0p2CNeiu1zdXDyNlxZRrO5+vk1az7
	 w62fKMRvNjJdpfJOda/wPcLo/xs/bWLY7rr/R1yGtDgbS1ZH7MaTrnas2XdvjWob80o92
	 2bKyA2SPx2tcqhqMD6Rm/YfX8O4kyFJORzO302BjZNFc768PVn8HBWGZw7FRRrz8AdLBt
	 9qZPWCsVF6R9crFtircsmDspwXmbvG2G6i4uVEViGXmfxWSuhrxzlFvwtLIjyyCHlT03e
	 KuxJ2fL8or/OspqFXcsu0ZOKGjABEuBvxc0qb+qitwtT02zj0ltcBbr+cU2XpqXluHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HYG9j3R1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F96606A6B8;
	Fri, 11 Dec 2026 12:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F96606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HYG9j3R1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796992523; x=1828528523;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Re95WwLsAjOXDLLkmgPUhUjsF5kcWArP2vXcBoZVR04=;
  b=HYG9j3R173Zn4gNpoHhHAVUGCR7zR5qHHo64n+1BliDqO2Dnwb8P7G/C
   Tpe/mPAVsYgYzL3/C5sl19+kg9yBjjfjceaPF3m9cMpgmQnmyO+60iJ24
   BW80QDRUUv6fdQDxNhJ/hFCDhMtUtqPGPKxAQsMmFQWn6VNi44Pmapp6h
   BqdupWXxuzX2UgYIGF7tRR9Sri7XF4lRi+qzb6XLrF3rZuOaHGAJ0fOUX
   efuP2nv+GozCL2EWXzA5d1cg33bUyMwqCOITB7lgkPecp8XhL0kdCMdXj
   UYsP8YrGWatXfi0oyfJE/VqHI20O78jfHcqsAXiWSBpZVyh+hLuLoyFsk
   A==;
X-CSE-ConnectionGUID: Nv+NKrT+Q/Wu6hTQTxUViA==
X-CSE-MsgGUID: xt8/539KTTGt7Su3nY70Nw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6027720"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6027720"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:35:22 -0800
X-CSE-ConnectionGUID: lIBx2WCUTi+3fortzu0Vug==
X-CSE-MsgGUID: ibl2yEzGTmikRKmrLTaB3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15650977"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:35:21 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:35:20 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 04:35:20 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.63) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:35:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gtnRf4mErkntU9rhB7/4dTHjWgZs2Ac09GvcjXMMp6c2UNVMzpDFt0+XBoOsbBRcML621ThmuF6bc4fStBagJPH6C1faor7cj0DctnLAdv2ioDXpEb2QQcDVyA17Fi8/2rZ3tqApnweFXP6MwLl86SO1sNh72hzWeVlvhRSIrWsbdphVwiwF2AEtNqvdtZhMiSJoISJ5xzRx3uCvJBqAR8TPQvVLLWyl0sok7ZzbkN+M/eEDQGHx/mE7d+5VbBgzycaQrq+a+hRo7EfCFwKJu14O8+FwNFTkw6W/e35/SKGiWv0+cdNEAKotX/pDJKWiYjr7PVjCM4mOHRosOfKH/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Re95WwLsAjOXDLLkmgPUhUjsF5kcWArP2vXcBoZVR04=;
 b=U2hRmd8J671UkiYH4J6BpJd2Tqf8kSI6eon74Uu8M1gMQg4UG/nWsmNEAixO7WAauCoKoT6hJ3Nv98Ii9459djiVlGSUPhsxICFowr06yuYGdkXXl6qWrxikM4UiWcUj0uYvBjcJweQSfmq/02P39JHS4WdXZNwPpCX+/3jJpHu2NQ0J9YWx3DpwMHgV2NT3oUSPqg9sYWwAjtHbYJLyLk2c8QIo4PtuKEmYIBI/MUJ8SpWvmfyA8gqQZUsngnSmcO4VFE7Zo5emEnmOauSnSeMFfGxFaTRxg3iUazU8iEW2NwQ33XTuE61jlqbKx5KpcegatZOnzMHnDeD+STAzhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA3PR11MB969295.namprd11.prod.outlook.com
 (2603:10b6:806:532::19) by SN7PR11MB7540.namprd11.prod.outlook.com
 (2603:10b6:806:340::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 12:35:17 +0000
Received: from SA3PR11MB969295.namprd11.prod.outlook.com
 ([fe80::53b5:53b9:22ba:c194]) by SA3PR11MB969295.namprd11.prod.outlook.com
 ([fe80::53b5:53b9:22ba:c194%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:35:17 +0000
From: "Olech, Milena" <milena.olech@intel.com>
To: Zxyan Zhu <zxyan0222@gmail.com>, Richard Cochran
	<richardcochran@gmail.com>, Thomas Gleixner <tglx@kernel.org>, John Stultz
	<jstultz@google.com>, Jonathan Corbet <corbet@lwn.net>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Maxime Chevallier <maxime.chevallier@bootlin.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
	"linux-stm32@st-md-mailman.stormreply.com"
	<linux-stm32@st-md-mailman.stormreply.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, Shuah Khan
	<skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, "Stephen
 Boyd" <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Russell King <rmk+kernel@armlinux.org.uk>,
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, Huacai Chen
	<chenhuacai@kernel.org>
Subject: RE: [RFC net-next 1/3] ptp: add shared-memory mmap for physical PHC
Thread-Topic: [RFC net-next 1/3] ptp: add shared-memory mmap for physical PHC
Thread-Index: AQHdiKLeuUDPwCijeEWD4OJ3yQBoH7dXxJPw
Date: Fri, 11 Dec 2026 12:35:17 +0000
Message-ID: <SA3PR11MB9692951787EB89F7716E2845E18E532@SA3PR11MB969295.namprd11.prod.outlook.com>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
 <20261210123421.2340826-2-zxyan0222@gmail.com>
In-Reply-To: <20261210123421.2340826-2-zxyan0222@gmail.com>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA3PR11MB969295:EE_|SN7PR11MB7540:EE_
x-ms-office365-filtering-correlation-id: 23c287d8-b146-4623-c7b6-08df5783365b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|4143699003|11063799006|5023799004|261009223027099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|6133799003|921020|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261028144727099003|38070700021|10067099003;
x-microsoft-antispam-message-info: 91PLHvooCG0OJYJRb7dwCgQZZJ8k21PNs7J8Q/rJorThescLpKRuJn0Qklf85RePx0t4rlvTVeBq8pV6GNEKBR+8+vXlRUKlIp0wk61iMDccG2Caj2QVGrA0CaAg2dczuxpKOiMX1HLdTGtiPK5jCCqxWMy9PLz4K+6SdTj7kwjfqX4rpv3G84nJ/+2IQ2JeiTin+4EG0+AteBePuSYyvduWCUFr/VlTEnRdDarqySPf1bITDEbRAyqi+hAawkNYLIrh77+JC7elqS7lo4NKu+u4vSJXVtMqN5MLNIcr+7gDeUoYx0aCGQK51nj9fI7KoWl6oX1IAfEbBDKuoIBc2WGTnOYn98BBewxe/AWoMzbru5OYeclzRoTUHtDoHBw1ldu7ccEzr8/VKS6tOV3fiSmKjYEgg1aFdxrUkCehfYKXyQRqa0W9LMeqaOIBqPb2khAwySaW7v7/tZWDIwtr3ToQCIkAl8+c2J+YkAS9I00JOnKuhYk+5FdZybFLuZMqtwUZwfOy1ryOdrhrM6LYTe5ya6e2lCBVjkVTZh6kPcufNUH4lq5vKZYd0kJs7lVe4jXGGlRJSnzI6E+khBOhrhtzV2jN+8vHwN2mWAKXxHDlP0/TBY5E3Et5D+fAgKXIEtu2HkkhaZVxU7FmzYD3BESzIASUnLWUI4tkjUQMSa5XtFpkyg4Mb7FhSjcJggV6yi3dzP34yWVzDEILHQuwG0zrfO66Y5GdOoWgdUYSmL8mBPYRDIfbww9E6V29vOCP
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB969295.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(5023799004)(261009223027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(6133799003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?WFgxGQzZ9+qwC39bBZFV18a6cgaUqlwhRlQKQfsrdJuBFELlnQ8OGBLHxXEv?=
 =?us-ascii?Q?BnzD6nOWdoInDkLyysD5DQI/zKqp/TtpLtC1J+vHSEDJaVYFIDRTiWnjbOBo?=
 =?us-ascii?Q?QsW4GKSLxli+MbEjLlZRv2lzageD/OgESkpC7702D9e7Oaz7YVlJ5pEsINYk?=
 =?us-ascii?Q?OXkRgO6KtKSqKUi3QpIVmxIrnkfTN7MecBgjgUR2RYYSDCQ5tyL1VI2kqXtS?=
 =?us-ascii?Q?zZf9dDR1ksxrZxaebdG5JG45vm18pudQOiwbw5GmWwZN6P2rBGos2+wP1GSO?=
 =?us-ascii?Q?ex+SPX+Kfzcv+cNCjkgfe/AAucLPg2crxLq4PmfJ0vVMlJcAHHT0Aulf1Lxt?=
 =?us-ascii?Q?AHnGACIFa4lTlnutphH/F0RpcRP/c9iOEkRIsmaSAebuDTJWTcPq5YC6lIEz?=
 =?us-ascii?Q?lyH7ukbrSoc/8uKtG0Wp+FHsRstR9OTpMiEJGEdwTezySStlvYbvQxNZ64HI?=
 =?us-ascii?Q?oGhkbkuNWmRvbeeVOf+4bR+Hkpz9pfmxAaYi6LJPr6p39ptGqJQ6CYMgVV13?=
 =?us-ascii?Q?uIBUah28utV0B4nkDivbPHbL6i2PLMX8F5PbLcsepHioaInfd5WmByVxkuQd?=
 =?us-ascii?Q?hBI3VnmmhHSvB32+MiF0sXma54D3K3EtJFItWjlb6Yjljg0unE3SnHXjFRn7?=
 =?us-ascii?Q?VjKDNmxm4dAvALi4ppG8nCjZeuvrlqemqyYdo2vWjY39UAo92DhBvaSUMsUa?=
 =?us-ascii?Q?yyOteSA3Uzmm6e0P8HX7Yy/DtQ8RK3UL7ZXpcjxbj3BHAC9ozrET2ON0kRKA?=
 =?us-ascii?Q?Jsjg2KCHVqgkYwFpJ1woRaV8c1itEcOmd1Zt/Yr/n5h+3KF3gTtl+8JVw5RN?=
 =?us-ascii?Q?5dPmb+kXQTVWAc6qnm9SSOxCw9AgbHpDZCYmGxyhsh6yeTfdWER5W7Np21qm?=
 =?us-ascii?Q?EXrkmW1TZOyaUteMw50dtr8wY9jNp7B1ZSniiGmRpqGLWOSLur8hcrKQKy2o?=
 =?us-ascii?Q?OE+jWQdeZbSH3voWp8HUQBIA0lCtZNFiaPGognB+m5O8UijxHqs3J+bagBmm?=
 =?us-ascii?Q?7wlnvDBhqrx+ckyIu6VIg5gFHr5tWiDd1hS2Vgbz8uClf6VYwriCQgQXC4sA?=
 =?us-ascii?Q?VMFg3kmFlR6hAK/lg+6jlAPibX+DpG1Jwe2bJun3W9PdK6jDPkM6aKrmO5Ni?=
 =?us-ascii?Q?Gkt9xvge/yhQ1MLZKxdkTD5vNR3lEa9LXuaa2/q9LE2tznh0VTprRrE1xofu?=
 =?us-ascii?Q?fEvWKY9F/MYpD1sVPP1/Ue4KXTywafQipZLdOgml9RkF7OxKmKxy7whyjStn?=
 =?us-ascii?Q?bG+tOFiQKCt87SNeRCmbVJLufoOM2OqxX8JyxX71APAkVFTXi5hOC0xInfvl?=
 =?us-ascii?Q?HFO4hs8cQOrsLHnqMsf5fjck+UeMiDBvOmfobc4/hVrtNpWEMu7rQ+gX1zY0?=
 =?us-ascii?Q?Jh7eUhR2EaNe/gvNwKJpMVN55F0YW3pde43i+dtg2Nd0eFOhg0fcjU63oNT2?=
 =?us-ascii?Q?X2UVgeb8LmOv+UqoDktrjlT+vib1kWs4h8Gl6fiBqooLsU9gSN0YaRv0DwZ6?=
 =?us-ascii?Q?hJqU0IthHU+1jwX2gZZD3U8aOJ3EpEFU/gBd+T7yyqqkxmtshjYmrWfveYLz?=
 =?us-ascii?Q?lQKMqlOd5LByxP/Rv+TqsNoQ9g6FqfiT1a/eqWQ9/jkkR5T6Q+OCEKd/g+V3?=
 =?us-ascii?Q?ccsqjhmXSZVkHfBf2b2K+GaBERFNG8VkNC40iw+Az3BSjhQgrjL9JLKUmJ0p?=
 =?us-ascii?Q?WhYSeB85Sp6p7IS4RbWeJH1zD8VDT+UI9KR8HdVQ7r9E15qQWTH1Vb4ypwTe?=
 =?us-ascii?Q?oJ8nR5RSHw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: m3iJb05d8UiNj4Mi19S8HaWVqBhs5T9NpJrS7qtNsu1ouo+8uKiO5EC67PpqiOE7H7d7ZQo7VOnbYsR0DeU5GbAZedIm5iy/yGlgHdVARDjOBz9xrfZ+C5mlqoMsyRud8vrlkftzRFndTYzm+Xa/XgpAYG1psErkSpxk5RoN4Ae/iK68yrbJNruXmAXx03ZP4PQ+pPBpRGDooUC144b1JflickQrOSq4RDhONfbh5HtfGdOCyYciBXt0zNTGnS+PyLhdxY685PWFsJGedaBZcr8ctpUOeCr0wcm2Pcz9vL9/d2JTsZTEfS48svFgx/OOskH8qDy24tLlD20NpojwfA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB969295.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23c287d8-b146-4623-c7b6-08df5783365b
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 12:35:17.3853
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6uhPHjvefDEWt4JwLJWvMlndqZptRUvVu86L8smCWyRMezV1Rn/QtkdjiWJQ50upMu3HJ6dGOBqT3HIEfQEtFA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7540
X-OriginatorOrg: intel.com

On 10/12/2026 1:35PM, Zxyan Zhu wrote:

>
>Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
>---
> drivers/ptp/Makefile             |   2 +-
> drivers/ptp/ptp_clock.c          |   9 +
> drivers/ptp/ptp_mmap.c           | 317 +++++++++++++++++++++++++++++++
> drivers/ptp/ptp_mmap.h           |  18 ++
> drivers/ptp/ptp_private.h        |   3 +
> include/linux/ptp_clock_kernel.h |   5 +
> include/linux/timekeeping.h      |  17 ++
> include/uapi/linux/phc_mmap.h    |  32 ++++
> kernel/time/timekeeping.c        |   2 +
> 9 files changed, 404 insertions(+), 1 deletion(-)
> create mode 100644 drivers/ptp/ptp_mmap.c
> create mode 100644 drivers/ptp/ptp_mmap.h
> create mode 100644 include/uapi/linux/phc_mmap.h
>
>diff --git a/drivers/ptp/Makefile b/drivers/ptp/Makefile
>index 0464a586bed2..2181f98730e9 100644
>--- a/drivers/ptp/Makefile
>+++ b/drivers/ptp/Makefile
>@@ -3,7 +3,7 @@
> # Makefile for PTP 1588 clock support.
> #
>=20
>-ptp-y					:=3D ptp_clock.o ptp_chardev.o ptp_sysfs.o ptp_vclock.o
>+ptp-y					:=3D ptp_clock.o ptp_chardev.o ptp_sysfs.o ptp_vclock.o ptp_mma=
p.o
> ptp_kvm-$(CONFIG_X86)			:=3D ptp_kvm_x86.o ptp_kvm_common.o
> ptp_kvm-$(CONFIG_HAVE_ARM_SMCCC)	:=3D ptp_kvm_arm.o ptp_kvm_common.o
> obj-$(CONFIG_PTP_1588_CLOCK)		+=3D ptp.o
>diff --git a/drivers/ptp/ptp_clock.c b/drivers/ptp/ptp_clock.c
>index 67f53ab4df61..c52567c999d6 100644
>--- a/drivers/ptp/ptp_clock.c
>+++ b/drivers/ptp/ptp_clock.c
>@@ -21,6 +21,7 @@
> #include <uapi/linux/sched/types.h>
>=20
> #include "ptp_private.h"
>+#include "ptp_mmap.h"
>=20
> #define PTP_MAX_ALARMS 4
> #define PTP_PPS_DEFAULTS (PPS_CAPTUREASSERT | PPS_OFFSETASSERT)
>@@ -473,6 +474,12 @@ struct ptp_clock *ptp_clock_register(struct ptp_clock=
_info *info,
> 				    ptp, &ptp_perout_loopback_ops);
> 	}
>=20
>+	if (info->has_mmap) {
>+		err =3D ptp_mmap_init(ptp);
>+		if (err)
>+			pr_warn("failed to initialize PHC mmap (%d)\n", err);
>+	}
>+
> 	return ptp;
>=20
> no_pps:
>@@ -541,6 +548,8 @@ int ptp_clock_unregister(struct ptp_clock *ptp)
> 	if (ptp->pps_source)
> 		pps_unregister_source(ptp->pps_source);
>=20
>+	ptp_mmap_exit(ptp);
>+
> 	/* The final put, normally here, will invoke ptp_clock_release(). */
> 	put_device(&ptp->dev);
>=20
>diff --git a/drivers/ptp/ptp_mmap.c b/drivers/ptp/ptp_mmap.c
>new file mode 100644
>index 000000000000..cc79dfad54ef
>--- /dev/null
>+++ b/drivers/ptp/ptp_mmap.c
>@@ -0,0 +1,317 @@
>+// SPDX-License-Identifier: GPL-2.0-only
>+/*
>+ * PTP hardware clock shared-memory mmap (physical PHC).
>+ *
>+ * Adds a per-PHC miscdevice exposing a single read-only page in the
>+ * phc_mmap_abi layout, refreshed periodically by the PTP core using the
>+ * clock's cross-timestamp callback.  Userspace maps the page once and re=
ads
>+ * the PHC time without a system call, interpolating via the CPU counter.
>+ */
>+
>+#include <linux/hrtimer.h>
>+#include <linux/kref.h>
>+#include <linux/math64.h>
>+#include <linux/miscdevice.h>
>+#include <linux/mm.h>
>+#include <linux/module.h>
>+#include <linux/slab.h>
>+#include <linux/timekeeping.h>
>+#include <linux/phc_mmap.h>
>+
>+#include "ptp_private.h"
>+#include "ptp_mmap.h"
>+
>+#define PTP_MMAP_PERIOD_MS 10
>+
>+static int ptp_mmap_period_ms =3D PTP_MMAP_PERIOD_MS;
>+module_param_named(ptp_mmap_period_ms, ptp_mmap_period_ms, int, 0644);
>+MODULE_PARM_DESC(ptp_mmap_period_ms,
>+		 "PHC shared-memory refresh period in ms (default 10)");
>+
>+struct ptp_mmap {
>+	struct ptp_clock *ptp;
>+	struct miscdevice miscdev;
>+	struct hrtimer timer;
>+	struct page *page;
>+	struct phc_mmap_abi *abi;
>+	struct kref kref;
>+	struct mutex timer_lock;	/* serializes map/unmap against exit() */
>+	atomic_t map_count;
>+	bool removed;
>+	char name[32];
>+};
>+
>+static void ptp_mmap_free(struct kref *kref)
>+{
>+	struct ptp_mmap *m =3D container_of(kref, struct ptp_mmap, kref);
>+
>+	if (m->page)
>+		__free_page(m->page);
>+	kfree(m);
>+}
>+
>+static void ptp_mmap_refresh(struct ptp_mmap *m)
>+{
>+	struct system_device_crosststamp xtstamp =3D { };
>+	struct phc_mmap_abi *abi =3D m->abi;
>+	struct timespec64 ts;
>+	u32 seq;
>+	int ret;
>+
>+	if (!abi || !m->ptp->info->getcrosststamp)
>+		return;
>+
>+	ret =3D m->ptp->info->getcrosststamp(m->ptp->info, &xtstamp);
>+	if (ret) {
>+		WRITE_ONCE(abi->clock_status, PHC_MMAP_STATUS_UNKNOWN);
>+		return;
>+	}
>+
>+	ts =3D ktime_to_timespec64(xtstamp.device);
>+
>+	/* seqlock write: even -> odd (update in progress) -> even */
>+	seq =3D le32_to_cpu(READ_ONCE(abi->seq_count)) + 1;
>+	WRITE_ONCE(abi->seq_count, cpu_to_le32(seq));
>+	smp_wmb();	/* publish seq_count before the data below */
>+
>+	WRITE_ONCE(abi->counter_value, cpu_to_le64(xtstamp.sys_counter.cycles));
>+	WRITE_ONCE(abi->time_sec, cpu_to_le64(ts.tv_sec));
>+	WRITE_ONCE(abi->time_frac_sec,
>+		   cpu_to_le64(mul_u64_u64_div_u64(ts.tv_nsec, 1ULL << 63,
>+						   NSEC_PER_SEC) << 1));
>+	WRITE_ONCE(abi->clock_status, PHC_MMAP_STATUS_SYNCHRONIZED);
>+	smp_wmb();	/* publish the data before clearing seq_count */
>+	WRITE_ONCE(abi->seq_count, cpu_to_le32(seq + 1));
>+}
>+
>+static enum hrtimer_restart ptp_mmap_tick(struct hrtimer *t)
>+{
>+	struct ptp_mmap *m =3D container_of(t, struct ptp_mmap, timer);
>+
>+	ptp_mmap_refresh(m);
>+	hrtimer_forward_now(t, ms_to_ktime(ptp_mmap_period_ms));
>+
>+	return HRTIMER_RESTART;
>+}
>+
>+/* Start the refresh timer on the first mapping and stop it on the last
>+ * unmapping.  The mutex serializes the start/stop against ptp_mmap_exit(=
)
>+ * and against concurrent map/unmap, so the timer is never armed after it
>+ * has been cancelled.
>+ */
>+static void ptp_mmap_timer_start(struct ptp_mmap *m)
>+{
>+	mutex_lock(&m->timer_lock);
>+	if (atomic_inc_return(&m->map_count) =3D=3D 1 && !m->removed) {
>+		ptp_mmap_refresh(m);
>+		hrtimer_start(&m->timer, ms_to_ktime(ptp_mmap_period_ms),
>+			      HRTIMER_MODE_REL_SOFT);
>+	}
>+	mutex_unlock(&m->timer_lock);
>+}
>+
>+static void ptp_mmap_timer_stop(struct ptp_mmap *m)
>+{
>+	mutex_lock(&m->timer_lock);
>+	if (atomic_dec_and_test(&m->map_count))
>+		hrtimer_cancel(&m->timer);
>+	mutex_unlock(&m->timer_lock);
>+}
>+
>+static void ptp_mmap_vma_open(struct vm_area_struct *vma)
>+{
>+	struct ptp_mmap *m =3D vma->vm_private_data;
>+
>+	kref_get(&m->kref);
>+}
>+

map_count is incremented once per mmap in ptp_mmap_timer_start, but
decremented on every VMA close in ptp_mmap_timer_stop.

open is called when an existing VMA is duplicated and here it takes
a kref but not a map_count reference?

After a fork, if the parent unmaps first, map_count drops to 0 and the
timer is cancelled while the child still has the page mapped.
The child's close then takes map_count to -1, and the next mmap sees 0
instead of 1, so the timer is not restarted...

In the meantime, afaiu clock_status stays SYNCHRONIZED?

Please consider adding a map_count increment in ptp_mmap_vma_open.

BR,
Milena

(...)

>--=20
>2.34.1
>
>
>
