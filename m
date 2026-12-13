Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797136759;
	b=VU50sHduiSXV4vuv4Zg4MXgN4LlU0dJ16d3ZI8V42oPKP8La0qn3jbzCx9QaUN9lwe3p
	 r1ImNJ4NfX7VnMktGmyvTCd9FNUuRhGoeb8LdfPTgMhb6Z2696qPHYIxqZUBNfF9CwRil
	 9V6WLJgm08GTtBjgOGT4B8As6htm/WcGnFJBRITTHNccdh+98MW7eFqI/nyOkF6Zb/XJ5
	 tyUl9C9hbYz7GBeDUwMXDI5dFRFJEC4PlflgZcqFm6KJjouX1PQS8sgoNZBghOmzhU3o3
	 nkgYlcKt6fepsJKVwpJNnHOddviHEwbEO58wg6u/yW2zsnPefpbY7M2SwPpSrRRBlmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136759;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=bvMGdI3NGty9t3UYbKuLTUFVZc71ZOjHqaRbyJsEUBw=;
	b=iZUC+DRBtcrx7yawjxz/QtucIof0BHr24A75wD7rU3oULUb3PsZ5P0DHfPb4e8iTJD+z
	 NgepSPpJzy4ZNYKGDypmE19RO62sQmTKPE0YQujHM1sJldrXGylbRNx/WAPYgJVLCq0Av
	 k7nZLznsBJ9euFQgPTDSYUXwWCNynROeP9tSJQzpADm0xokUT5NXaI5I0aENkdJvY3JGC
	 7xMGkpbFlJuC1fnUDzI5OBXPba9eRnEIbTC1nORsNh605a0fWj+WJfy0dogQNZFZraTxH
	 jTEUsR7Q0tYW2MCZz4q+K8KPqXmva1mhZUo09JcGPutV9AU3pMPY62DaYkRQ4xPpY6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=OkBxka9S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.21
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazolkn19010021.outbound.protection.outlook.com [52.103.13.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8B1606A329;
	Sun, 13 Dec 2026 04:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D8B1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=OkBxka9S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gWGaPC83oxotETzl9wzCgO3JDDiOFW/8unXioAqfcnH2kQjaIyTK+fYgrVfcTc4RAYu2hgi0m3tjo5Nzt9fIxogdmV4a6cgpjBxPmh0ykRrtFArc/hPLDMd6ypSoZlHaAKsJioJe5tXnJt0A6wfoz+xnyYiIz8mM3A2CRXmplpRVx7/bkkcGQevjePoh3OgH4m/+A6mxfTMY6rIjJjrs/8XAfsXeOI/8sReyqBZBG8pB7GXfNTiTH0OdzmHdlIUW7WDJAnGvTkRivPf7A5tZ0D1Ipp93b+jUMNxcgkNRQ6gum3xhxgGODlbFzbw+/XOU5f7v6jQe8UErd1tp4yokDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bvMGdI3NGty9t3UYbKuLTUFVZc71ZOjHqaRbyJsEUBw=;
 b=iAucIZH41IDrtM9jqLtA1cq5wYNaLiE0TD5WN6A/GdK53oMFjKanTacLKC8HM28h8IduX+pMl9bskkbr0xxwR/zTw7srSvz5IOqlxhzU0FlTezl2+FC1gKiPmJM+3ILz670B+cq8PunkUf1nRGpeCG9yQ4hIeOTU9MQP/SPn5lwe/zbA93OriEQrKqzapE9SADkEpquyi4Rgt1Z2hwcp4f++/zj3GzqiQ3SQ76daKC79nrkks7o5WyfAsgf33MSTf9H2Upke0Frg1fAPKEcko4jMwnbCUuLYdYvascJ+lqYbAJwDL0SFyDMxOGI1a9OHrw9qEi56Wz9DIeygb1Vatg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bvMGdI3NGty9t3UYbKuLTUFVZc71ZOjHqaRbyJsEUBw=;
 b=OkBxka9SmPsAv9tjkYXr/s8h9s+ftt6nDHDKZsKq+dPa0NibbJDdid/cki+QD+gIGIpKqZJXFYquy9MotXTMB2o7Y3byCk2pjEBk2KowMEx4p/74oS4VKzGGrHEeeLUKCXSjbBhwrxrH7WearDoHzeVnBvZ9kCp1QyfnuCzGk622Huio9/OXzim3PqupUeoBesxfsnKdmSGspIRXuS6npeuOQhJ7F5CxmhUYU4wZF/VfFmadtrXNc1AM4vxvYNl3Mw2yzkdrNrInT2t92ndrbGIHDYStjbRJWOGM8PS4H9QRWUwDbC30jT1fKg68J0nwkEmUgGv9khj42N0+hu637A==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 CH8PR20MB995349.namprd20.prod.outlook.com (2603:10b6:610:2ea::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sun, 13 Dec
 2026 04:39:16 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.005; Sun, 13 Dec 2026
 04:39:16 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
To: "brendan.higgins@linux.dev" <brendan.higgins@linux.dev>,
	"david@davidgow.net" <david@davidgow.net>, "raemoar63@gmail.com"
	<raemoar63@gmail.com>
CC: "linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
	"kunit-dev@googlegroups.com" <kunit-dev@googlegroups.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] kunit: string-stream: use "%s" format in
 string_stream_append()
Thread-Topic: [PATCH] kunit: string-stream: use "%s" format in
 string_stream_append()
Thread-Index: AQHdiqyGiEpxI3TbB02n/ByyGZaVZw==
Date: Sun, 13 Dec 2026 04:39:16 +0000
Message-ID:
 <DM5PR20MB213432FE4DEDF83C0E02F805D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|CH8PR20MB995349:EE_
x-ms-office365-filtering-correlation-id: 5cea5429-2e62-42bd-a792-08df58d30bc4
x-microsoft-antispam:
 BCL:0;ARA:14566002|4040399003|19110799012|8060799015|4140399003|39105399006|19101099003|8062599012|31061999003|22141099003|15030799006|15080799012|41001999006|24121999003|22091999003|40105399003|26121999007|260806224601699006|3430499035|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?gb2312?B?d3RYeDBMdm41RDU0dEp4bW1zNy8xenlUTUppWU4rdmpqYWdERVpscDh4VWc0?=
 =?gb2312?B?UlplQjVuby9GR1o0WHRQdnJwakpCUVF6NEVNU1FyK1RiWHZpdHFURkJWeENN?=
 =?gb2312?B?VE0wbHdyR0xQQ1ZqMkkzc2pVVUUwRzR0OWVtd296cUdUcno0dkJPcEJxL3Jz?=
 =?gb2312?B?U25VTGIzM3ZmN3VxdCs1UVVwaDkvVEhjd2VQMDFRalQvMEpGSThDK2diR0wv?=
 =?gb2312?B?M0I2K0NmTFk0aWJBMU95RWdOZHE1czFDeDE0UUh3TTMyd3ljN2hTUXhIbW1K?=
 =?gb2312?B?dysveXE2S1dMZGo2K1VZc3owK0J6cXRVWFp5S0Z3YUdER3hYT3l0cWNaU3JZ?=
 =?gb2312?B?WWtmcVdzVGpSdmVXMDJzc25PSDVqRmxNdjdCNHU3L2ZUL1d5dHNqWDNDQmNB?=
 =?gb2312?B?cnU3NFVvZTV0VmVEeE9QcS8xOFhoTUJDRVJJem1VeW9ucElURzNmMHpsc0JM?=
 =?gb2312?B?VHpmcWtjZEFRMDByY01iaFFaQ1orenQvNGZJYXJTSDhRWnJkQnZQT2Zrd1U4?=
 =?gb2312?B?YVZ0SzVMejdIVHpVLzVteDYxaE1SRGhOZ3ZYZ0NTQXowbDR1NEttV2thUUpl?=
 =?gb2312?B?NFFBSUkvVzAzNWdoZ0pobXBCNTlBMk5VVmxxNnM4QnBTdjAzaWRGd1haZ1cy?=
 =?gb2312?B?Y1RBa3ZGVjkxaU5waXRWOGF2NmVETTIvMThqaXoyV2ZzcVdYYjh2UFlmZlho?=
 =?gb2312?B?elJ1ZE9uWVhPdXBjZTVmUlg0SVRUUzB5QnM3RVlPTDJuck95RUdaNEJJczB5?=
 =?gb2312?B?L29PMVdEdWVxTzdlMTR6ZUpaUmgyczROYVRzdWtsb2ptTlJzbmRXeHlVQXh2?=
 =?gb2312?B?U3FFYlpyWXRPZGkxWFl1eno5Y0hlVUYzTmxTMXpKSk9nZVRvSFBjOXAvWmpR?=
 =?gb2312?B?VktZWEpBVHN5T2NFeThGYjl0NDVBaVYvTFNSOUxiN280VitlVm5TSlFWK2Mw?=
 =?gb2312?B?ODV1S3R2QkZEREZ3KzNWS1BDaEhqbEpQanAvQ3FySk44cmwrVlVMRjd6Q052?=
 =?gb2312?B?NjJ3dHgxZ3hzSjIwMEpOdVc3a0VFRVdaMGZTQkgxaXdRWGNtanN2TFp6T1Jq?=
 =?gb2312?B?MnFMOE0zV29PTWpPMnJSVEN4aUNHMFpnejlndFpkQjhDN2hZZ2NqZXhYVzlo?=
 =?gb2312?B?ZHRhUnpjSytYL2srTDV6ZityMnBDZ2FEVHJyYnRPRHpQemtkN2l5MmNmbW5j?=
 =?gb2312?B?OVJFWUFnODd0SU1ZRUJvL1FrRmFva1psTi9mdGVwbVd1MlE3aUF2WDUxZVE4?=
 =?gb2312?B?ek9VdXNDUkNIVkhOTFNiKzV0c3kvTE14TVcxN3RySUFpSitMUzQ2SmRzRXQz?=
 =?gb2312?B?SUFiS0ZhTFNobk01SXVhWjVOaXNRRDMrazJNeW5zelEzUWt6NHIxckdoOUxR?=
 =?gb2312?B?WGE5ZWxrQmNjQnJwUjB4eUNkNk1XcFpISE5qWXRacUtvL1NVTzh6c2cyNkFP?=
 =?gb2312?B?aUYyZkVTNmRmRFdGUlhGZzlBT0ZFekRZaXlVYk5mZXV6bnRUNHZxNGE0SWxs?=
 =?gb2312?B?cEpDRnVsdjNBaGJnZTV5ZjByTXQ1dlFmYnFZQTJGWk9QOXNDZjZLZWd3dE94?=
 =?gb2312?Q?vT1qNOYwegDEqgzF0oAxGGBhY=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?VUtLWlBLaEdwRE1VQU15eGwxdWhKWE12NTl0dVNTL0JCMHo2d1ZldnZLMUNF?=
 =?gb2312?B?WkdJcndON29EdkM5VTJrOGxkazltUEZPWCtPMFFySGNvRCt3clFRZ1M4RFkz?=
 =?gb2312?B?SngxVFczRzA0RDUzZ3EwYUJLMENsc0lOelhaUThhbmV3QktwNE9RQkVWU2Na?=
 =?gb2312?B?ZW1xcHJjYXhUb0NoSFFad0lzejl3eVptZjUwZUVwQkk3Y09reFM5YmVnY2Ru?=
 =?gb2312?B?VmFnVFJNR0J2a1FkdmlBSUhHZnFtVHhubHRIREtHK2V2aFZOVkRUSjZuUHR6?=
 =?gb2312?B?QmxxOTM2YkxzZS9LNXpsYVhNaHpXbU9id1lLNmVvTkNjUWR6ajVMNXEvSnhz?=
 =?gb2312?B?SWtHdW9kNjllWlpJQlZiZmZ4NFFBRE9aNnNaWkhFQ05mc2FXQk1iME5LRU5I?=
 =?gb2312?B?VUdNcjRIZkNHN1dwOUxla21aZ2w3dVBzc0JmS3hzV0FabEYwcEpLbDU3dStM?=
 =?gb2312?B?V0JJUjdFdmxPR0NjVVE1dTRWaGJJVEhJZTZ3L3pHenE1MjRnNjh6L0cyZVRT?=
 =?gb2312?B?dExFcVVVNmd3N1A0ckZrNi9wcDFyWUF4NS9zTUZkNjJ6VXpVd1o1NjVpajA2?=
 =?gb2312?B?ZThKTjhXVG10MW8vMW43UUo5ZzdzK0RIcTQrOGlvQnNaUUhmNHBRZmxlU3Iw?=
 =?gb2312?B?WFlmK2JMcHVVbytLNHNIc1VrSEtMYjh0VUNTWEdkUzIwSjAxTnNrRXBEdjlU?=
 =?gb2312?B?WjZrUFE0MWhxNFpaM25ZRDlmZFMrTEl2c3pEYW9MR2diVHdkNTBsWFBsRXIy?=
 =?gb2312?B?ZkxXQ3AwVmtjUFc3T1ZLQnRYQ3dXMWxJT3cvYm4xZHl3ZE5BMnBkY1BVL0M1?=
 =?gb2312?B?a3ZBT0xVeEE0UEorSWxNd1lVRzlqMDdGMCtqZHljWnhacjFJRDhIN3hHOXNm?=
 =?gb2312?B?SGl4NlZBWERzNG8wM2VQZThLbmloaURHVTJQS1VHR1IwZklreGdmTUdvWFU0?=
 =?gb2312?B?enFLRjFiaDBRZFFBZFU2ZDZEZ0x1cDNKVURTeVJrMm9JQjdoMXBYUW9NU1Bo?=
 =?gb2312?B?eFUrcDhFS0hnYmV0K1JXMS9SVWJURWxLRnFZQ0V0QzhDVzZXdlppdWlMbGlw?=
 =?gb2312?B?YStHK2QzRmNCZjlOVS9uNjROc0ZDT01BbWUwcExMaWoxa01mQ1BYN2VpU3h3?=
 =?gb2312?B?K2UxaXV2TGZEaDdkNXRVWjZMamxEc29JTlEzdWVMSnUxQ0svb2tCWWdkSEE2?=
 =?gb2312?B?SFg5TS82ajFVYTVueUNjM3pQSDNBaDk5YUZNV1BocnQxMU5EQzFkNmtKTCtm?=
 =?gb2312?B?VHk0RHRkVE5qQXhNNkt2RkNPSDk2YkV3YWxrcnI4ajh3QTRIL2VkdG55RldP?=
 =?gb2312?B?ZTBzc2FCK0JIRzVLclcyMElUR0gyTGFUZXZDV0FQZUx6N3BuOHBLOEJBWTlR?=
 =?gb2312?B?YnY5N0R1bU9qd0swYXVmcDhqSCtCWDhad2luVlN4N3B2T1U5dE5CMyt0K0wx?=
 =?gb2312?B?Ukx6dkhIOVpvK0QzcG9TRCtPcVpVMjRlWUZIVFFhR2J1RDYvRWNKLzNNWGZE?=
 =?gb2312?B?eGhiWk4wMnNFL3hKcWFkRll4OVhXL1JlZG9DaTBlZFQzZDB3eis1VHYvOWpy?=
 =?gb2312?B?MGJQRENmYXFXTjdFWXAwejdLRlVXUHk3TXd4MmI1eWlNZFA4RDVaNDJWRkZU?=
 =?gb2312?B?MWozSGVzNVJNOEhaSENFV0xmWW93by9nVTVjZGN1RERCZ093Z2FiNmcwZ3VJ?=
 =?gb2312?B?MitUS0JkNjlCNVA3elZpaGIyVUxRZGR0RmtyemIreXptbXdqTUo1UnBYcFJo?=
 =?gb2312?B?eXJqVDhUZnBGaWh4ZzA4WlRKTXVzOWhrWWNYTkdzc2lWZEw3b1RiUks1NVd5?=
 =?gb2312?B?YVNXaE9Yc2p1Q0taY3dPbDdabFJTQ3dPQ0VnZ1NocS9selVvZ2NvR1h6djdy?=
 =?gb2312?Q?hpm+c3ls0HHUQ?=
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM5PR20MB2134.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cea5429-2e62-42bd-a792-08df58d30bc4
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 04:39:16.8591
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR20MB995349

RnJvbTogbHVuYSBsaXRlIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgoKc3RyaW5nX3N0
cmVhbV9hcHBlbmQoKSBwYXNzZXMgb3RoZXJfY29udGVudCBhcyB0aGUgZm9ybWF0IHN0cmluZyB0
bwpzdHJpbmdfc3RyZWFtX2FkZCgpLgoKV2hlbiB0aGUgc291cmNlIHN0cmVhbSBjb250YWlucyBw
cmludGYgZm9ybWF0IHNwZWNpZmllcnMsIHZzbnByaW50ZigpCnJlYWRzIG1pc3NpbmcgdmFyaWFk
aWMgYXJndW1lbnRzIGZyb20gcmVnaXN0ZXJzIG9yIHRoZSBzdGFjay4gIiVuIgp0cmlnZ2VycyBh
IGZvcm1hdF9kZWNvZGUoKSB3YXJuaW5nLCBhbmQgcG9pbnRlciBzcGVjaWZpZXJzIHN1Y2ggYXMK
IiVzIiBkZXJlZmVyZW5jZSB1bmluaXRpYWxpemVkIHZhbHVlcy4KClBhc3MgIiVzIiBhcyB0aGUg
Zm9ybWF0IHN0cmluZyB0byBzdHJpbmdfc3RyZWFtX2FkZCgpIHNvCm90aGVyX2NvbnRlbnQgc3Rh
eXMgbGl0ZXJhbCB0ZXh0LiBBZGQgYSBLVW5pdCByZWdyZXNzaW9uIHRlc3QgY292ZXJpbmcKIiVz
JXMlcyVzJW4iIGZvciBub3JtYWwgYW5kIGF1dG8tbmV3bGluZSBzdHJlYW1zLgoKQXNzaXN0ZWQg
YnkgQW50aWdyYXZpdHkgYW5kIEdlbWluaSBmb3IgcGF0Y2ggZHJhZnRpbmcgYW5kIFFFTVUgdGVz
dGluZy4KCkZpeGVzOiBkMWZhZGVmMTk0MDAgKCJrdW5pdDogdGVzdDogYWRkIHN0cmluZ19zdHJl
YW0gYSBzdGQ6OnN0cmVhbSBsaWtlIHN0cmluZyBidWlsZGVyIikKU2lnbmVkLW9mZi1ieTogbHVu
YSBsaXRlIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgotLS0KVGVzdGVkIG9uIHJpc2N2
NjQgUUVNVSB2aXJ0IHdpdGggS0FTQU4gYW5kIGxvY2tkZXAgZW5hYmxlZDsgYWxsIDEzCnN0cmlu
Zy1zdHJlYW0tdGVzdCBjYXNlcyBwYXNzLgoKIGxpYi9rdW5pdC9zdHJpbmctc3RyZWFtLXRlc3Qu
YyB8IDI3ICsrKysrKysrKysrKysrKysrKysrKysrKysrKwogbGliL2t1bml0L3N0cmluZy1zdHJl
YW0uYyAgICAgIHwgIDIgKy0KIDIgZmlsZXMgY2hhbmdlZCwgMjggaW5zZXJ0aW9ucygrKSwgMSBk
ZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2xpYi9rdW5pdC9zdHJpbmctc3RyZWFtLXRlc3QuYyBi
L2xpYi9rdW5pdC9zdHJpbmctc3RyZWFtLXRlc3QuYwppbmRleCA3NzM0ZTMzMTUuLjFlYWRlNWM4
YyAxMDA2NDQKLS0tIGEvbGliL2t1bml0L3N0cmluZy1zdHJlYW0tdGVzdC5jCisrKyBiL2xpYi9r
dW5pdC9zdHJpbmctc3RyZWFtLXRlc3QuYwpAQCAtMzc2LDYgKzM3NiwzMiBAQCBzdGF0aWMgdm9p
ZCBzdHJpbmdfc3RyZWFtX2FwcGVuZF9hdXRvX25ld2xpbmVfdGVzdChzdHJ1Y3Qga3VuaXQgKnRl
c3QpCiAJCQkgICAiT3JpZ2luYWwgc3RyaW5nXG5BcHBlbmRlZCBjb250ZW50XG5Nb3JlIHN0dWZm
XG5Bbm90aGVyQW5kIGFnYWluXG4iKTsKIH0KIAorLyogQXBwZW5kaW5nIGEgc3RyZWFtIGNvbnRh
aW5pbmcgZm9ybWF0IHNwZWNpZmllcnMgcHJlc2VydmVzIGxpdGVyYWwgdGV4dC4gKi8KK3N0YXRp
YyB2b2lkIHN0cmluZ19zdHJlYW1fYXBwZW5kX2Zvcm1hdF9zcGVjaWZpZXJfdGVzdChzdHJ1Y3Qg
a3VuaXQgKnRlc3QpCit7CisJc3RydWN0IHN0cmluZ19zdHJlYW0gKnN0cmVhbSwgKm90aGVyLCAq
bmV3bGluZV9zdHJlYW07CisKKwlzdHJlYW0gPSBrdW5pdF9hbGxvY19zdHJpbmdfc3RyZWFtKHRl
c3QsIEdGUF9LRVJORUwpOworCUtVTklUX0FTU0VSVF9OT1RfRVJSX09SX05VTEwodGVzdCwgc3Ry
ZWFtKTsKKworCW90aGVyID0ga3VuaXRfYWxsb2Nfc3RyaW5nX3N0cmVhbSh0ZXN0LCBHRlBfS0VS
TkVMKTsKKwlLVU5JVF9BU1NFUlRfTk9UX0VSUl9PUl9OVUxMKHRlc3QsIG90aGVyKTsKKworCW5l
d2xpbmVfc3RyZWFtID0ga3VuaXRfYWxsb2Nfc3RyaW5nX3N0cmVhbSh0ZXN0LCBHRlBfS0VSTkVM
KTsKKwlLVU5JVF9BU1NFUlRfTk9UX0VSUl9PUl9OVUxMKHRlc3QsIG5ld2xpbmVfc3RyZWFtKTsK
KwlzdHJpbmdfc3RyZWFtX3NldF9hcHBlbmRfbmV3bGluZXMobmV3bGluZV9zdHJlYW0sIHRydWUp
OworCisJc3RyaW5nX3N0cmVhbV9hZGQoc3RyZWFtLCAicHJlZml4ICIpOworCXN0cmluZ19zdHJl
YW1fYWRkKG90aGVyLCAiJSVzJSVzJSVzJSVzJSVuIik7CisJS1VOSVRfRVhQRUNUX0VRKHRlc3Qs
IHN0cmluZ19zdHJlYW1fYXBwZW5kKHN0cmVhbSwgb3RoZXIpLCAwKTsKKwlLVU5JVF9FWFBFQ1Rf
U1RSRVEodGVzdCwgZ2V0X2NvbmNhdGVuYXRlZF9zdHJpbmcodGVzdCwgc3RyZWFtKSwKKwkJCSAg
ICJwcmVmaXggJXMlcyVzJXMlbiIpOworCisJS1VOSVRfRVhQRUNUX0VRKHRlc3QsIHN0cmluZ19z
dHJlYW1fYXBwZW5kKG5ld2xpbmVfc3RyZWFtLCBvdGhlciksIDApOworCUtVTklUX0VYUEVDVF9T
VFJFUSh0ZXN0LCBnZXRfY29uY2F0ZW5hdGVkX3N0cmluZyh0ZXN0LCBuZXdsaW5lX3N0cmVhbSks
CisJCQkgICAiJXMlcyVzJXMlblxuIik7Cit9CisKIC8qIEFkZGluZyBhbiBlbXB0eSBzdHJpbmcg
c2hvdWxkIG5vdCBjcmVhdGUgYSBmcmFnbWVudC4gKi8KIHN0YXRpYyB2b2lkIHN0cmluZ19zdHJl
YW1fYXBwZW5kX2VtcHR5X3N0cmluZ190ZXN0KHN0cnVjdCBrdW5pdCAqdGVzdCkKIHsKQEAgLTUy
Myw2ICs1NDksNyBAQCBzdGF0aWMgc3RydWN0IGt1bml0X2Nhc2Ugc3RyaW5nX3N0cmVhbV90ZXN0
X2Nhc2VzW10gPSB7CiAJS1VOSVRfQ0FTRShzdHJpbmdfc3RyZWFtX2FwcGVuZF90ZXN0KSwKIAlL
VU5JVF9DQVNFKHN0cmluZ19zdHJlYW1fYXBwZW5kX2F1dG9fbmV3bGluZV90ZXN0KSwKIAlLVU5J
VF9DQVNFKHN0cmluZ19zdHJlYW1fYXBwZW5kX2VtcHR5X3N0cmluZ190ZXN0KSwKKwlLVU5JVF9D
QVNFKHN0cmluZ19zdHJlYW1fYXBwZW5kX2Zvcm1hdF9zcGVjaWZpZXJfdGVzdCksCiAJS1VOSVRf
Q0FTRShzdHJpbmdfc3RyZWFtX25vX2F1dG9fbmV3bGluZV90ZXN0KSwKIAlLVU5JVF9DQVNFKHN0
cmluZ19zdHJlYW1fYXV0b19uZXdsaW5lX3Rlc3QpLAogCUtVTklUX0NBU0Uoc3RyaW5nX3N0cmVh
bV9wZXJmb3JtYW5jZV90ZXN0KSwKZGlmZiAtLWdpdCBhL2xpYi9rdW5pdC9zdHJpbmctc3RyZWFt
LmMgYi9saWIva3VuaXQvc3RyaW5nLXN0cmVhbS5jCmluZGV4IDUxYmE0MGViZi4uNTFlZTYwZTUy
IDEwMDY0NAotLS0gYS9saWIva3VuaXQvc3RyaW5nLXN0cmVhbS5jCisrKyBiL2xpYi9rdW5pdC9z
dHJpbmctc3RyZWFtLmMKQEAgLTE0OCw3ICsxNDgsNyBAQCBpbnQgc3RyaW5nX3N0cmVhbV9hcHBl
bmQoc3RydWN0IHN0cmluZ19zdHJlYW0gKnN0cmVhbSwKIAlpZiAoIW90aGVyX2NvbnRlbnQpCiAJ
CXJldHVybiAtRU5PTUVNOwogCi0JcmV0ID0gc3RyaW5nX3N0cmVhbV9hZGQoc3RyZWFtLCBvdGhl
cl9jb250ZW50KTsKKwlyZXQgPSBzdHJpbmdfc3RyZWFtX2FkZChzdHJlYW0sICIlcyIsIG90aGVy
X2NvbnRlbnQpOwogCWtmcmVlKG90aGVyX2NvbnRlbnQpOwogCiAJcmV0dXJuIHJldDsKCmJhc2Ut
Y29tbWl0OiBjN2U2ZTk1NDQ0ZjhjZTAwNjM1NGMyNzYyMjBjYmNmMTk0OGQwODZhCg==
