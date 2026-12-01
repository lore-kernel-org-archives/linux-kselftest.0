Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131989;
	b=42CJ9bjpPow+3A/EGaKm/xdSRhlneC/azNonXwhy+A5w68bw7blQ51ZwOJtia5gmUBTc
	 rPGjcPYwXSGnXPOt6jTgqBUtmy03C7QEepOwMb+pXRKQWxGmTH8ShvzamDCEN4M+irjaD
	 2F/l+dvfDlPhwysC6YstNYnjTcAZg8HfQvfnfGB62uqoYGItXegmKt+QkTRJxy+ZBeFlC
	 aPCKylYsFER1IX55bApPSItutMMVMIvX8K+ELex5JJVmFoPBYr8eUDe+Zzl+wNQTHJRSZ
	 epTDUEOrWysWMXwNA//IPVPFxLaMIXuZywYYBDg+cIV0/llt8Vacfpk45F5Q7EFaXtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131989;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5Bf2EuCsHIKYRTyv5cIbRuiGbl6ueARVBUaGwf6nWeI=;
	b=JL3f3AaI+XZ3dsAdJEIIsN5tt51LobRduuMghpXMrzz6fvlAeIDmZSd2azvo5WmH4onS
	 YbGzwZvXqcPW0fpV4atnC6qTr+UXz/3KQPfrtL9iaouJcDV6N+G/WbaOrBMueVi5Swn95
	 voU7xCY8Ly4IIkGP4Rnl81jBiVcTIs+kmduj/gMTjzF17JiHuC8UifSvp2fplkYcZhBVr
	 0nPk98CrS1oK1b4oiqFqvlbPyZQYe/staovd0UU8bof69Bjeps8Obgq75xjEqXBWImmc5
	 hZ49WTSAbO41uwWVRuY7jsC649ojfHbbei3/WXAwrUG5SLwxLp9KAC89GYy63YC1lpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91AB606A31A;
	Tue,  1 Dec 2026 13:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: b9f01484ed8b11f19a56ed5b684f684d-20261201
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_TXT, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_DIGIT_LEN
	HR_FROM_NAME, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS, HR_TO_COUNT
	HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME, IP_UNTRUSTED, SRC_UNTRUSTED, IP_LOWREP
	SRC_LOWREP, SA_UNTRUSTED, SA_LOWREP, SA_EXISTED, SN_UNTRUSTED
	SN_LOWREP, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	CIE_BAD, CIE_GOOD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO
	GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:02ec68bd-73ca-4aee-b72d-465c1c74886a,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:02ec68bd-73ca-4aee-b72d-465c1c74886a,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:9ed030575f7340e07492e298e4c7914b,BulkI
	D:2612012133055G7OY7N6,BulkQuantity:0,SF:19|66|72|78|81|82|83|102|127|153|
	865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:
	nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,B
	RE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b9f01484ed8b11f19a56ed5b684f684d-20261201
X-User: zhangminghui01@kylinos.cn
Received: from zmh-y9000p [(123.118.210.172)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1520020197; Tue, 01 Dec 2026 21:33:00 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
To: netdev-bot+sashiko@kernel.org
Cc: Minghui Zhang <zhangminghui01@kylinos.cn>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>
Subject: Re: [PATCH net] selftests: nettest: reject negative and out-of-range integer values
Date: Tue,  1 Dec 2026 21:32:39 +0800
Message-ID: <20261201133239.20585-1-zhangminghui01@kylinos.cn>
In-Reply-To: <179612783154.3146.2116613211232217894@kernel.org>
References: <20261130115512.57185-1-zhangminghui01@kylinos.cn> <179612783154.3146.2116613211232217894@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

The high-severity finding is valid. The low-severity item describes the
same root cause. v2 rejects a leading '-' after optional leading
whitespace before calling strtoul(), and adds wrapped-negative cases to
the testing matrix.

The parser and loopback tests now pass with both x86_64 and ELF32 i386
userspace binaries.

Thanks.

pw-bot: cr
