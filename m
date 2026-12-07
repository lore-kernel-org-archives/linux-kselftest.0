Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643768;
	b=MWVXRnlwmEiYCa/cblYyQMNElDI6z3AzCjSnFGYNtYwwecyfkkY6nvOtjnn9cmAwNQfA
	 umapqe0FTQrBbMnRRW2pFl8iFcHckXjKu8JJgfkpYeE2jN+AKWM1Fc+aQZjJOviLai3Tl
	 Tu9I8M9W0ncGJkej1xIRxhemO64pdohcH751trCCjoR9hVoYqsn7IMxDJcY+zjjpSvpta
	 ZUVcBlaLxmhQFTBTxks8QT42qsT5ykX4yGSGC9qu5bdmnyV3hir0PwODQEfhrMAlCHVzG
	 d+BEK2gqtc3DONSxnCmT3OmIx9B7eOkKZsJ4hgVEClIx4IbW0xGWHbtdAZ1KcFgjarg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=;
	b=qxl9HIGTEM8DX3Dp9lIy1y8+hlmsS/jwLNLVbQ3JU/s/9eBM3PNErtxR8lJlE3dn5cTj
	 alfn4Gnzv0R1yIwm3wn+Xlcpc/qDCnecHsGvXlfdpT/LDoeikV6aFF37vgW4e4XU9aI2A
	 rxuXJHPQT77PpkqyGxKBjjREI6kTPJAsinlGU0UxnTzGiSWdHXhwSMOC8aofxtuj1c+9k
	 jV/GVkgGgyxoPX6d2QKiFY4W7AYK93h1unm5OCfvRf7y+uEOYwYj8V31GCc5zCymzO24m
	 45dDyd+IOJZ64xBpod0O6aGFV8m0mZsuA0u9cEPc9Rx8YMrv7hoY8V6Enw8jbymc2Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XHZiqs3t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H2NySs/w";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BA1606A322
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 11:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6BA1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XHZiqs3t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H2NySs/w
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQFQ83347496
	for <linux-kselftest@vger.kernel.org>; Mon, 7 Dec 2026 11:42:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=; b=XHZiqs3tfyu3XpFe
	qDD97eaPvXHGBDI+5dlWbwN+fAEm1G/TZ5j7OCiq7i6c7aVHL2pdXzrWiTnetmGx
	3Z5V8jt0+Fgir1JkVItDnUWF5EPbmNVfZQOevcOp6bJGf11lXKC8VH28d9t1NUjy
	m3Zp32PQSdlnSVsu+lUTDnkzFhZn0lQtAOGKcxHJ8z3k6F0kfxQKgiweHL/EoKPi
	Tg//khwWfTrVBp6HuXtZv7338tldF1K6uunfKvJ8P/2wAUCN+6STJE8/5FdngNYr
	MK3JDh84insdBrPV4MwNEdeNtmm0NYqHnCI3HS+PBvdhlkGVNxbA0tFtWQWCYL5s
	ykKzhg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk5759v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 11:42:47 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94960131b4eso622588085a.3
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 03:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643763; x=1797248563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=;
        b=H2NySs/wfnidwR5ps/ORyYihZrinIZycOURQugDr5dJJcPIjW8BLQ6eLU3XnNJj6VV
         Co7PI65H3L6Hhvrxlwn2qBNZjHcJakIqdDfACLmXaMku6YAN1udga5qLyM1ZOWzkYjlk
         wR8vGNtzwe6OONuuMBBLtgjyv3MX2LJcBB0GssYTgxKlTcv0jXX2CtCskhKqlTU8oywE
         GUj/sMgedCq+fxe/k/BfTmNmaxD1YxdjAvYHwOlZIBVEu8PsGWN043AOWQSZOfFC37NY
         t/kx4b02oTy5a/j2tVpzpE6sriKcME9gsaaUCfYECsSjeH3pAO97ihSGDYTv55kkLM1f
         97bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643763; x=1797248563;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=;
        b=BzMxvn0+ncI4WIdWr19GF+RuAR6tTvvaxAtSJ3UtIkqh7Jw4ujf8XcdPeCe3d+IcRB
         2z1e3r8/IXo9ZG8DQnOkhzzNfOgN3I3rPcy+jyWddSMVsuVKBRl0MZI1P4ozVpJxjbEw
         ZnpPo+qNeutUQEbUD/mamv1rwX47vTgEN7G2vwpsS/mkvTkOGDcXJf9MZUjIJYP4W+Zn
         8WHTCip99VHvHlBYl4gZ4mbODO2eZQJm3JWz4jC2tNZusbNgj6sPDjtUAK4aRPT+rJmj
         oRmxvKiWrrJJZPXbIlonTO+SSiQiGRNWnx7mJSZKHmyLgip7/YI5/w9duJm+822lZKR0
         9mTA==
X-Forwarded-Encrypted: i=1; AL+hErH7KoIZNnrZ5vYNYbs287eE95ECLP/Wz6HpoknA3/ujl1lxLAG/D83bELOfURYXen76sDg44nyzu7+KXc1bwno=@vger.kernel.org
X-Gm-Message-State: APuU4Z84UWg+Wmn1jNdAckrmt7jNnb3+k7smra9m+FxeIt23whMGC+Ga
	QYUxKWdwYwrGdSyJ3G1d0ZqhQcXJ8Fam2hoGoRT/wE/fldbbk/3SUwBgYS71OjdW1RnnAM3Bugd
	pGQBC2fYNgfJe5ajrZfzuyDNzDU7lyRLz7fD6UINJ4OAgS3hhaTWRpHAwWDsvcES71y2iiKI=
X-Gm-Gg: AZFdTZexdDrC9XCf0je4OxVnvjqBguU3nCuAZD3VgKon3Ejz4UslnvLR3G8poCbjyiW
	i1bth6D8C7e/0gTRamqD20VlT8rjUYKRtd8iHWcy3ZaY4f5dum9HJ2XYw11akHZilaDl8rU0Hma
	bKwe+0tqdkbhKpGjR8cTu670nLyKDE458tH6QFrK2Y7XVDQLY6pJR/YS8Ejyoq/9VAHBxAn2F1g
	oMigZEIL47fTTI4stgMcpo5uoMVcVO5Ypg/oGXVjrj0UI/qDcTWprYQvXqdelgNQ+/4mcdy/Yag
	7Z9Q0PSIKzhevt6x+w3N6pJpZJREUMPjvfN9STNtO+N1+rAEf6V4Ou2LCSM82lLOg3JkRozBEpN
	XrTZ6Kx8VmMNNotgynwXNit8bv6p7tK7rziGYsb6oeyg7PcXYRonGEbBILYXajOf0ee6G6f7hWY
	m2gm+sbq2UmYWXQ0uIL0hT6/CKrDksx+LbLgXrZI1HWfLJjr1VcJu5xmkPd1euYg==
X-Received: by 2002:a05:620a:2913:b0:93f:167e:d990 with SMTP id af79cd13be357-94a82dd7483mr1450830985a.50.1796643763187;
        Mon, 07 Dec 2026 03:42:43 -0800 (PST)
X-Received: by 2002:a05:620a:2913:b0:93f:167e:d990 with SMTP id af79cd13be357-94a82dd7483mr1450827785a.50.1796643762757;
        Mon, 07 Dec 2026 03:42:42 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17d428asm210535175e9.4.2026.12.07.03.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:41 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Shuah Khan <shuah@kernel.org>, Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bamvor Jian Zhang <bamv2005@gmail.com>,
        Jonathan Corbet <corbet@lwn.net>, linux-gpio@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/2] gpio: virtuser: add a selftest
Date: Mon,  7 Dec 2026 12:42:40 +0100
Message-ID: <179664375691.62285.11952195811077072957.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201142703.900902-1-rongh7426@gmail.com>
References: <20261201142703.900902-1-rongh7426@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX241b9tfDApZS
 rpi+eqU3CffbrEFpHdVlg1FwOm2VO1RLtxwt3hOacun+bhdRStEaRJBRE1C9BleI4l762u7tpgD
 7zjeNgvvtHtntt0m6uN+D569RIJUhDI=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b169bb7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=SGp9OhRWwx7w_kg9oLgA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: xhNrrzTEGZ7zOc0jSwVhnz809zwwk4Ci
X-Proofpoint-ORIG-GUID: xhNrrzTEGZ7zOc0jSwVhnz809zwwk4Ci
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX50zdVaHD/olM
 nBa/1WOjLmzDV89fU66IBqbDSAo28qKGALwp4bmBSd8Fi9RuSSSgztMJRe6nHqqukO+Zljri5Fm
 g5/lo9ViX4+0BaLSr8aO269diNeNlUbMCncETrQXx6gt5aTdxX7u5nBrV83OSkRQrnpvNmXSaK1
 y8lC5MJTeiK2/F0w3qVXYBquWWtqG0c5sfJyFsoqfxyJYbZ+c3XmEx97+mXabSX9HLeJ/pI8lsU
 GVlQUFNVKrxrhEr835roemGfUX3r58x1WSAIk/Lpj4RvWoy6xvMcIpV/Vz3zHVE+ZM1mALd14Vi
 zkQtq/fkOnD8Tpj8mhw9UQGgGlUoYpTlJMRP7ON7m91hRYfPckEWtNqRvAPa3fny9faMR8/qKl9
 HRH76ML9tBi2uKps/3aMFlttkTodKJhdvSvDbeIPXk9dsY6o+UxibszJ1s7hWSkwkJNXnVdjEia
 doqATUSkcK/NXS9HiLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070036


On Tue, 01 Dec 2026 22:27:01 +0800, Lin Tzu Yang wrote:
> gpio-virtuser has no selftest yet, while gpio-sim and gpio-aggregator
> do. Patch 2 adds one, driving the consumer against a gpio-sim chip.
> Writing it turned up a documentation mismatch, fixed in patch 1, and
> two driver bugs, fixed separately against gpio/for-current:
> 
> - "gpio: virtuser: fix one-byte overflow in lookup entry key show"
>   (20261201024151.872725-1-rongh7426@gmail.com, sent earlier today):
>   test 2.3 reads back a 4095-byte key. Without that fix the read
>   still returns the right bytes, but KASAN reports the overflow.
> - "gpio: virtuser: report the right dev_name before the device is
>   live" (sent just before this series): without it, test 1.1 fails
>   with "dev_name changed when the consumer was enabled".
> 
> [...]

Applied, thanks!

[1/2] Documentation: gpio: virtuser: list the accepted direction values
      https://git.kernel.org/brgl/c/0c19b9aaa1344cc79766d4cb97ce5688f191c087

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
